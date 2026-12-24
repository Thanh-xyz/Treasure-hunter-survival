#!/usr/bin/env python3
"""Unit tests for THS Data Validator with isolated positive and negative fixtures.
Covers schema validation, source-equivalence mutations, and multi-source provenance.
"""

from __future__ import annotations

import json
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))
from tools.validate_ths_data import validate_all


class TestValidateThsData(unittest.TestCase):
    def setUp(self) -> None:
        self.temp_dir = tempfile.TemporaryDirectory()
        self.tmp_path = Path(self.temp_dir.name)

        self.configs_dir = self.tmp_path / "configs"
        self.wiki_dir = self.tmp_path / "wiki"
        self.data_dir = self.tmp_path / "data"

        shutil.copytree(ROOT / "assets/assets-ths/code-analysis/configs", self.configs_dir)
        shutil.copytree(ROOT / "docs/wiki_cache", self.wiki_dir)
        shutil.copytree(ROOT / "data", self.data_dir)

    def tearDown(self) -> None:
        self.temp_dir.cleanup()

    def test_positive_baseline_passes(self) -> None:
        """Baseline datasets in temp dir must validate cleanly with True."""
        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertTrue(ok, "Baseline validation must succeed")

    def test_negative_card_name_mutation(self) -> None:
        """Mutating a card name must cause source-equivalence validation to fail."""
        cards_file = self.data_dir / "cards/ths_cards.json"
        with cards_file.open("r", encoding="utf-8") as f:
            cards = json.load(f)
        cards[0]["name"] = "Fabricated Card Name"
        with cards_file.open("w", encoding="utf-8") as f:
            json.dump(cards, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Card name mutation must fail source-equivalence validation")

    def test_negative_card_stat_range_mutation(self) -> None:
        """Mutating a card stat max_value must cause source-equivalence validation to fail."""
        cards_file = self.data_dir / "cards/ths_cards.json"
        with cards_file.open("r", encoding="utf-8") as f:
            cards = json.load(f)
        # Find card with stats
        for c in cards:
            if c.get("stats"):
                c["stats"][0]["max_value"] += 999.0
                break
        with cards_file.open("w", encoding="utf-8") as f:
            json.dump(cards, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Card stat mutation must fail source-equivalence validation")

    def test_negative_quest_category_or_type_mutation(self) -> None:
        """Mutating a quest category or type must cause source-equivalence validation to fail."""
        quests_file = self.data_dir / "quests/ths_quests.json"
        with quests_file.open("r", encoding="utf-8") as f:
            quests = json.load(f)
        quests[0]["category"] = 999
        quests[0]["type"] = 999
        with quests_file.open("w", encoding="utf-8") as f:
            json.dump(quests, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Quest category/type mutation must fail source-equivalence validation")

    def test_negative_item_cost_mutation(self) -> None:
        """Mutating an item cost must cause source-equivalence validation to fail."""
        items_file = self.data_dir / "items/ths_items.json"
        with items_file.open("r", encoding="utf-8") as f:
            items = json.load(f)
        # Mutate item cost
        for it in items:
            if it.get("cost"):
                it["cost"][0]["value"] += 999
                break
        with items_file.open("w", encoding="utf-8") as f:
            json.dump(items, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Item cost mutation must fail source-equivalence validation")

    def test_negative_box_pack_chance_mutation(self) -> None:
        """Mutating a box pack chance must cause source-equivalence validation to fail."""
        boxes_file = self.data_dir / "boxes/ths_boxes.json"
        with boxes_file.open("r", encoding="utf-8") as f:
            boxes = json.load(f)
        # Mutate first pack chance
        boxes[0]["packs"][0]["chance"] = round(boxes[0]["packs"][0]["chance"] + 1.0, 4)
        with boxes_file.open("w", encoding="utf-8") as f:
            json.dump(boxes, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Box pack chance mutation must fail source-equivalence validation")

    def test_negative_boss_card_mapping_mutation(self) -> None:
        """Mapping a major boss to an invalid or non-boss card ID must fail validation."""
        bosses_file = self.data_dir / "bosses/ths_bosses.json"
        with bosses_file.open("r", encoding="utf-8") as f:
            bosses = json.load(f)
        bosses["major_bosses"][0]["card_id"] = 999999
        with bosses_file.open("w", encoding="utf-8") as f:
            json.dump(bosses, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Major boss invalid card mapping must fail validation")

    def test_negative_wiki_schedule_or_reward_mutation(self) -> None:
        """Mutating wiki-derived Arena schedule or match duration must fail validation."""
        arena_file = self.data_dir / "arena/ths_arena.json"
        with arena_file.open("r", encoding="utf-8") as f:
            arena = json.load(f)
        arena["pvp_arena"]["match_duration_seconds"] = 999
        with arena_file.open("w", encoding="utf-8") as f:
            json.dump(arena, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Wiki rule mutation must fail validation")

    def test_negative_clan_entities_traps_count(self) -> None:
        """Clan data having fewer than 5 traps must fail validation."""
        clan_file = self.data_dir / "clan/ths_clan.json"
        with clan_file.open("r", encoding="utf-8") as f:
            clan = json.load(f)
        clan["traps"].pop()  # Remove one trap
        with clan_file.open("w", encoding="utf-8") as f:
            json.dump(clan, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Clan missing traps must fail validation")

    def test_negative_world_objects_contains_unsupported_chests(self) -> None:
        """Injecting unsupported chests into wiki-synchronized ths_objects.json must fail validation."""
        obj_file = self.data_dir / "world/ths_objects.json"
        with obj_file.open("r", encoding="utf-8") as f:
            obj_data = json.load(f)
        obj_data["chests"] = [{"type": "Wood Chest", "box_id": 276}]
        with obj_file.open("w", encoding="utf-8") as f:
            json.dump(obj_data, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Unsupported chests in ths_objects.json must fail validation")

    def test_negative_manifest_missing_hash(self) -> None:
        """Empty or missing source_sha256 in manifest must be fatal."""
        manifest_file = self.data_dir / "manifest/ths_source_manifest.json"
        with manifest_file.open("r", encoding="utf-8") as f:
            manifest = json.load(f)
        manifest[0]["sources"][0]["source_sha256"] = ""
        with manifest_file.open("w", encoding="utf-8") as f:
            json.dump(manifest, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Missing source hash in manifest must fail validation")

    def test_negative_manifest_missing_source_file(self) -> None:
        """Manifest pointing to nonexistent source file must be fatal."""
        manifest_file = self.data_dir / "manifest/ths_source_manifest.json"
        with manifest_file.open("r", encoding="utf-8") as f:
            manifest = json.load(f)
        manifest[0]["sources"][0]["source_file"] = "configs/NonexistentConfig.json"
        with manifest_file.open("w", encoding="utf-8") as f:
            json.dump(manifest, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Nonexistent source file in manifest must fail validation")

    def test_negative_manifest_omitted_secondary_source(self) -> None:
        """Omitting secondary source for Ingredients must fail validation."""
        manifest_file = self.data_dir / "manifest/ths_source_manifest.json"
        with manifest_file.open("r", encoding="utf-8") as f:
            manifest = json.load(f)
        for entry in manifest:
            if entry.get("domain") == "Ingredients":
                entry["sources"] = [entry["sources"][0]]  # Keep only primary, drop secondary
                break
        with manifest_file.open("w", encoding="utf-8") as f:
            json.dump(manifest, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Omitted secondary source must fail validation")

    def test_negative_exact_confidence_assigned_to_unresolved_data(self) -> None:
        """Assigning 'exact' confidence to a config_only unresolved ingredient must fail validation."""
        ing_file = self.data_dir / "ingredients/ths_ingredients.json"
        with ing_file.open("r", encoding="utf-8") as f:
            ingredients = json.load(f)
        for ing in ingredients:
            if ing.get("source_scope") == "config_only":
                ing["confidence"] = "exact"
                break
        with ing_file.open("w", encoding="utf-8") as f:
            json.dump(ingredients, f)

        ok = validate_all(
            data_dir=self.data_dir,
            configs_dir=self.configs_dir,
            wiki_cache_dir=self.wiki_dir,
        )
        self.assertFalse(ok, "Config-only unresolved data masquerading as 'exact' must fail validation")


if __name__ == "__main__":
    unittest.main()
