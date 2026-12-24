#!/usr/bin/env python3
"""Unit tests for THS Game Data Generator CLI, exit status, check mode, failure propagation,
and parser source-drift / deletion sensitivity.
"""

from __future__ import annotations

import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SCRIPT = ROOT / "tools/generate_ths_game_data.py"


class TestGenerateThsData(unittest.TestCase):
    def setUp(self) -> None:
        self.temp_dir = tempfile.TemporaryDirectory()
        self.tmp_path = Path(self.temp_dir.name)

        self.configs_dir = self.tmp_path / "configs"
        self.wiki_dir = self.tmp_path / "wiki"
        self.data_dir = self.tmp_path / "data"

        # Copy production configs and wiki_cache to temp dir for isolated testing
        shutil.copytree(ROOT / "assets/assets-ths/code-analysis/configs", self.configs_dir)
        shutil.copytree(ROOT / "docs/wiki_cache", self.wiki_dir)
        self.data_dir.mkdir(parents=True, exist_ok=True)

        # Baseline: run write to populate temp data dir via script CLI
        cmd = [
            sys.executable, str(SCRIPT),
            "--configs-dir", str(self.configs_dir),
            "--wiki-cache-dir", str(self.wiki_dir),
            "--data-dir", str(self.data_dir),
        ]
        res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        self.assertEqual(res.returncode, 0, f"Initial generation failed: {res.stdout}\n{res.stderr}")
        self.assertIn("Synchronization Complete: 25 domains processed", res.stdout)

    def tearDown(self) -> None:
        self.temp_dir.cleanup()

    def test_matching_files_pass_check(self) -> None:
        """When all files exist and match exactly, CLI --check must exit 0."""
        cmd = [
            sys.executable, str(SCRIPT), "--check",
            "--configs-dir", str(self.configs_dir),
            "--wiki-cache-dir", str(self.wiki_dir),
            "--data-dir", str(self.data_dir),
        ]
        res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        self.assertEqual(res.returncode, 0, f"Check mode should pass: {res.stdout}")
        self.assertIn("Synchronization Complete: 25 domains processed", res.stdout)

    def test_missing_file_causes_check_failure(self) -> None:
        """Deleting an output file must cause CLI --check to exit non-zero and omit 'Synchronization Complete'."""
        cards_file = self.data_dir / "cards/ths_cards.json"
        self.assertTrue(cards_file.exists())
        cards_file.unlink()

        cmd = [
            sys.executable, str(SCRIPT), "--check",
            "--configs-dir", str(self.configs_dir),
            "--wiki-cache-dir", str(self.wiki_dir),
            "--data-dir", str(self.data_dir),
        ]
        res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        self.assertNotEqual(res.returncode, 0, "Missing output file must produce non-zero exit")
        self.assertNotIn("Synchronization Complete", res.stdout)
        self.assertIn("CHECK FAIL", res.stdout)

    def test_mismatched_file_causes_check_failure(self) -> None:
        """Altering content of an output file must cause CLI --check to exit non-zero."""
        bosses_file = self.data_dir / "bosses/ths_bosses.json"
        self.assertTrue(bosses_file.exists())
        with bosses_file.open("w", encoding="utf-8") as f:
            f.write(json.dumps({"mutated": True}) + "\n")

        cmd = [
            sys.executable, str(SCRIPT), "--check",
            "--configs-dir", str(self.configs_dir),
            "--wiki-cache-dir", str(self.wiki_dir),
            "--data-dir", str(self.data_dir),
        ]
        res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        self.assertNotEqual(res.returncode, 0, "Mismatched file must produce non-zero exit")
        self.assertNotIn("Synchronization Complete", res.stdout)
        self.assertIn("CHECK FAIL", res.stdout)

    def test_source_domain_failure_causes_nonzero_exit_and_identifies_domain(self) -> None:
        """Deleting Card.json must cause domain failure, identify failed domain, and exit non-zero."""
        card_config = self.configs_dir / "Card.json"
        self.assertTrue(card_config.exists())
        card_config.unlink()

        cmd = [
            sys.executable, str(SCRIPT),
            "--configs-dir", str(self.configs_dir),
            "--wiki-cache-dir", str(self.wiki_dir),
            "--data-dir", str(self.data_dir),
        ]
        res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        self.assertNotEqual(res.returncode, 0, "Domain failure must cause non-zero exit")
        self.assertIn("DOMAIN FAILED: cards", res.stdout)
        self.assertNotIn("Synchronization Complete", res.stdout)
        self.assertIn("Synchronization FAILED", res.stdout)

    def test_schema_regression_restored_fields(self) -> None:
        """Verify restored source fields on cards, quests, and items without default collapse."""
        # Cards
        with (self.data_dir / "cards/ths_cards.json").open("r", encoding="utf-8") as f:
            cards = json.load(f)
        bosses = [c for c in cards if c.get("is_boss") is True]
        clan_bosses = [c for c in cards if c.get("is_clan_boss") is True]
        season_events = [c for c in cards if (c.get("season_event_type") or 0) > 0]
        self.assertEqual(len(bosses), 51, "Expected 51 boss cards")
        self.assertGreater(len(clan_bosses), 0, "is_clan_boss must have true values")
        self.assertGreater(len(season_events), 0, "season_event_type must have non-zero values")

        # Quests
        with (self.data_dir / "quests/ths_quests.json").open("r", encoding="utf-8") as f:
            quests = json.load(f)
        categories = {q.get("category") for q in quests}
        types = {q.get("type") for q in quests}
        self.assertGreaterEqual(len(categories), 5, f"Categories collapsed to {categories}")
        self.assertGreaterEqual(len(types), 10, f"Types collapsed to {types}")
        self.assertIn(1, categories, "Category 1 must be present")

        # Items
        with (self.data_dir / "items/ths_items.json").open("r", encoding="utf-8") as f:
            items = json.load(f)
        has_type = any((it.get("item_type") or 0) > 0 for it in items)
        has_box = any((it.get("box_id") or 0) > 0 for it in items)
        has_cost = any(len(it.get("cost", [])) > 0 for it in items)
        self.assertTrue(has_type, "item_type must be restored and non-zero")
        self.assertTrue(has_box, "box_id must be restored")
        self.assertTrue(has_cost, "cost list must be restored")

    def test_parser_source_drift_arena_entry_fee(self) -> None:
        """Modifying Arena entry fee in copied markdown must change generated output accordingly."""
        arena_md = self.wiki_dir / "arena.md"
        content = arena_md.read_text(encoding="utf-8")
        self.assertIn("Registration: the PvP Arena costs 10 Diamond", content)
        arena_md.write_text(content.replace("Registration: the PvP Arena costs 10 Diamond", "Registration: the PvP Arena costs 99 Diamond"), encoding="utf-8")

        cmd = [
            sys.executable, str(SCRIPT),
            "--configs-dir", str(self.configs_dir),
            "--wiki-cache-dir", str(self.wiki_dir),
            "--data-dir", str(self.data_dir),
        ]
        res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        self.assertEqual(res.returncode, 0, f"Generator should pass with modified markdown: {res.stdout}")

        with (self.data_dir / "arena/ths_arena.json").open("r", encoding="utf-8") as f:
            arena_data = json.load(f)
        self.assertEqual(arena_data["pvp_arena"]["entry_fee_diamonds"], 99)

    def test_parser_source_drift_final_war_budget(self) -> None:
        """Modifying Final War defender budget in copied markdown must change generated output accordingly."""
        fw_md = self.wiki_dir / "final-war.md"
        content = fw_md.read_text(encoding="utf-8")
        self.assertIn("200,000 Clan Diamond", content)
        fw_md.write_text(content.replace("200,000 Clan Diamond", "750,000 Clan Diamond"), encoding="utf-8")

        cmd = [
            sys.executable, str(SCRIPT),
            "--configs-dir", str(self.configs_dir),
            "--wiki-cache-dir", str(self.wiki_dir),
            "--data-dir", str(self.data_dir),
        ]
        res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        self.assertEqual(res.returncode, 0)

        with (self.data_dir / "final_war/ths_final_war.json").open("r", encoding="utf-8") as f:
            fw_data = json.load(f)
        self.assertEqual(fw_data["mechanics"]["defender_clan_diamond_budget"], 750000)

    def test_parser_source_drift_clan_unlock_day(self) -> None:
        """Modifying Clan unlock day in copied markdown must change generated output accordingly."""
        clan_md = self.wiki_dir / "clan.md"
        content = clan_md.read_text(encoding="utf-8")
        self.assertIn("On Day 7", content)
        clan_md.write_text(content.replace("On Day 7", "On Day 21"), encoding="utf-8")

        cmd = [
            sys.executable, str(SCRIPT),
            "--configs-dir", str(self.configs_dir),
            "--wiki-cache-dir", str(self.wiki_dir),
            "--data-dir", str(self.data_dir),
        ]
        res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        self.assertEqual(res.returncode, 0)

        with (self.data_dir / "clan/ths_clan.json").open("r", encoding="utf-8") as f:
            clan_data = json.load(f)
        self.assertEqual(clan_data["unlock_day"], 21)

    def test_parser_deletion_causes_failure(self) -> None:
        """Deleting required source text from markdown must cause generation to fail non-zero."""
        arena_md = self.wiki_dir / "arena.md"
        content = arena_md.read_text(encoding="utf-8")
        # Delete registration line
        arena_md.write_text(content.replace("Registration: the PvP Arena costs 10 Diamond", ""), encoding="utf-8")

        cmd = [
            sys.executable, str(SCRIPT),
            "--configs-dir", str(self.configs_dir),
            "--wiki-cache-dir", str(self.wiki_dir),
            "--data-dir", str(self.data_dir),
        ]
        res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        self.assertNotEqual(res.returncode, 0, "Missing required source phrase must cause generation failure")
        self.assertIn("DOMAIN FAILED: arena", res.stdout)


if __name__ == "__main__":
    unittest.main()
