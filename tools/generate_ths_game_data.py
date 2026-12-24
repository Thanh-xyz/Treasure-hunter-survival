#!/usr/bin/env python3
"""Generate authentic Treasure Hunter Survival runtime data from licensed configs and public wiki cache.

Owner Decision 2026-11-11:
Authorizes exact recreation and synchronization of gameplay data, names, numbers,
stats, tiers, drop rates, and rules from docs/wiki_cache/ and
assets/assets-ths/code-analysis/configs/.

Usage:
    python3 tools/generate_ths_game_data.py          # Generate/update all datasets
    python3 tools/generate_ths_game_data.py --check  # Verify datasets are in sync without writing
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple

ROOT = Path(__file__).resolve().parent.parent
CONFIGS = ROOT / "assets/assets-ths/code-analysis/configs"
WIKI_CACHE = ROOT / "docs/wiki_cache"
DATA = ROOT / "data"

STATS_REVISION = "2026-11-11"
DATA_VERSION = "ths_v4.3.6_sync"


def compute_file_sha256(filepath: Path) -> str:
    """Compute deterministic SHA-256 hex digest of a file."""
    if not filepath.exists():
        return ""
    h = hashlib.sha256()
    with filepath.open("rb") as f:
        while chunk := f.read(65536):
            h.update(chunk)
    return h.hexdigest()


def write_json(path: Path, data: Any, check_mode: bool = False, compact: bool = False) -> bool:
    """Write or verify deterministic JSON file. Returns True on success, False on mismatch or error."""
    try:
        if compact:
            serialized = json.dumps(data, separators=(",", ":"), ensure_ascii=False)
        else:
            serialized = json.dumps(data, indent=2, ensure_ascii=False, sort_keys=True) + "\n"

        encoded = serialized.encode("utf-8")

        if check_mode:
            if not path.exists():
                print(f"CHECK FAIL: {path} is missing!")
                return False
            with path.open("rb") as f:
                existing = f.read()
            if existing != encoded:
                print(f"CHECK FAIL: {path} does not match generated output!")
                return False
            print(f"CHECK OK: {path}")
            return True

        path.parent.mkdir(parents=True, exist_ok=True)
        with path.open("wb") as f:
            f.write(encoded)
        print(f"Generated -> {path} ({path.stat().st_size / 1024:.1f} KB)")
        return True
    except Exception as exc:
        print(f"ERROR: Failed writing or checking {path}: {exc}")
        return False


# -----------------------------------------------------------------------------
# WIKI CACHE PARSERS (docs/wiki_cache/)
# -----------------------------------------------------------------------------

def parse_wiki_ingredients(wiki_cache_dir: Path) -> Dict[str, Dict[str, Any]]:
    path = wiki_cache_dir / "ingredient.md"
    if not path.exists():
        raise FileNotFoundError(f"Wiki cache missing: {path}")
    text = path.read_text(encoding="utf-8")
    rows = re.findall(r"<tr>(.*?)</tr>", text, re.DOTALL)
    result = {}
    for r in rows[1:]:
        cols = re.findall(r"<td.*?>(.*?)</td>", r, re.DOTALL)
        if len(cols) >= 3:
            col0, col1, col2 = cols[0], cols[1], cols[2]
            name_m = re.search(r"<strong>(.*?)</strong>", col0) or re.search(r"<mark.*?>(.*?)</mark>", col0)
            if not name_m:
                raise ValueError(f"Missing ingredient name in row: {r}")
            name = name_m.group(1).strip()
            tier_m = re.search(r"Tier\s*(\d+)", col0)
            if not tier_m:
                raise ValueError(f"Missing tier for ingredient {name} in {path}")
            tier = int(tier_m.group(1))
            max_m = re.search(r"Max:\s*(\d+)", col0)
            max_cap = int(max_m.group(1)) if max_m else None
            code_m = re.search(r"(Stone_\d+)\.png", col2)
            if not code_m:
                raise ValueError(f"Missing Stone_X code for ingredient {name} in {path}")
            code = code_m.group(1)
            sources = [re.sub(r"<.*?>", "", s).strip().rstrip(",") for s in re.findall(r"<span.*?>(.*?)</span>", col1)]
            sources = [s for s in sources if s]
            desc = re.sub(r"<.*?>", " ", col0).strip()
            result[code] = {
                "name": name,
                "tier": tier,
                "max_cap": max_cap,
                "description": desc,
                "sources": sources,
            }
    if not result:
        raise ValueError(f"Failed to parse any ingredients from {path}")
    return result


def parse_wiki_mobs(wiki_cache_dir: Path) -> List[Dict[str, str]]:
    path = wiki_cache_dir / "mobs.md"
    if not path.exists():
        raise FileNotFoundError(f"Wiki cache missing: {path}")
    text = path.read_text(encoding="utf-8")
    mobs = re.findall(r"<tr><td>.*?<figcaption><p>(.*?)</p></figcaption>.*?</td><td>(.*?)</td><td>(.*?)</td></tr>", text, re.DOTALL)
    result = []
    for m in mobs:
        name = m[0].strip()
        zone = re.sub(r"<.*?>", "", m[1]).strip()
        reward = re.sub(r"<.*?>", "", m[2]).strip()
        result.append({"wiki_name": name, "zone": zone, "reward": reward})
    if not result:
        raise ValueError(f"Failed to parse any mobs from {path}")
    return result


def parse_wiki_bosses(wiki_cache_dir: Path) -> List[Dict[str, Any]]:
    path = wiki_cache_dir / "boss.md"
    if not path.exists():
        raise FileNotFoundError(f"Wiki cache missing: {path}")
    text = path.read_text(encoding="utf-8")
    rows = re.findall(r"<tr>(.*?)</tr>", text, re.DOTALL)
    result = []
    for r in rows[1:]:
        cols = re.findall(r"<td.*?>(.*?)</td>", r, re.DOTALL)
        if len(cols) >= 3:
            name_m = re.search(r"<figcaption><p>(.*?)</p></figcaption>", cols[0])
            if not name_m:
                raise ValueError(f"Missing boss name in row: {r}")
            name = name_m.group(1).strip()
            spawn = re.sub(r"<.*?>", " ", cols[1]).strip()
            rewards_html = cols[2]
            last_hit = []
            participate = []
            kill_tiny = []

            if "Last hit:" in rewards_html or "Last Hit:" in rewards_html:
                parts = re.split(r"<mark.*?><strong>(.*?):</strong></mark>", rewards_html)
                for i in range(1, len(parts), 2):
                    sec_title = parts[i].lower()
                    sec_content = parts[i + 1]
                    clean_items = [re.sub(r"^\s*[-*•]\s*", "", item).strip() for item in re.split(r"<br>|\n", sec_content)]
                    clean_items = [re.sub(r"<.*?>", "", it).strip() for it in clean_items if it.strip()]
                    if "last" in sec_title:
                        last_hit.extend(clean_items)
                    elif "particip" in sec_title:
                        participate.extend(clean_items)
                    elif "tiny" in sec_title or "juior" in sec_title:
                        kill_tiny.extend(clean_items)
            else:
                items = [re.sub(r"^\s*[-*•]\s*", "", item).strip() for item in re.split(r"\/|<br>|\n", rewards_html)]
                last_hit = [re.sub(r"<.*?>", "", it).strip() for it in items if it.strip()]

            rewards = {"last_hit": last_hit}
            if participate:
                rewards["participate"] = participate
            if kill_tiny:
                rewards["kill_tiny"] = kill_tiny

            result.append({"wiki_name": name, "spawn": spawn, "rewards": rewards})
    if not result:
        raise ValueError(f"Failed to parse any bosses from {path}")
    return result


def parse_wiki_daily_activities(wiki_cache_dir: Path) -> List[Dict[str, Any]]:
    path = wiki_cache_dir / "daily-activities.md"
    if not path.exists():
        raise FileNotFoundError(f"Wiki cache missing: {path}")
    text = path.read_text(encoding="utf-8")
    rows = re.findall(r"<tr>(.*?)</tr>", text, re.DOTALL)
    result = []
    for r in rows[1:]:
        cols = re.findall(r"<td.*?>(.*?)</td>", r, re.DOTALL)
        if len(cols) >= 3:
            act_name_m = re.search(r"<strong>(.*?)</strong>", cols[0])
            act_name = act_name_m.group(1).strip() if act_name_m else re.sub(r"<.*?>", "", cols[0]).strip()
            level_req_m = re.search(r"\(Level\s*(\d+)\)", cols[0])
            level_req = int(level_req_m.group(1)) if level_req_m else None
            asia_times = [re.sub(r"<.*?>", "", t).strip() for t in re.split(r"<br>|\n", cols[1]) if re.sub(r"<.*?>", "", t).strip()]
            eu_us_times = [re.sub(r"<.*?>", "", t).strip() for t in re.split(r"<br>|\n", cols[2]) if re.sub(r"<.*?>", "", t).strip()]

            entry: Dict[str, Any] = {
                "name": act_name,
                "utc_asia": asia_times,
                "utc_eu_us": eu_us_times,
            }
            if level_req is not None:
                entry["level_requirement"] = level_req
            result.append(entry)
    if not result:
        raise ValueError(f"Failed to parse any daily activities from {path}")
    return result


def parse_wiki_objects(wiki_cache_dir: Path) -> List[Dict[str, Any]]:
    path = wiki_cache_dir / "object.md"
    if not path.exists():
        raise FileNotFoundError(f"Wiki cache missing: {path}")
    text = path.read_text(encoding="utf-8")
    lines = [line.strip() for line in text.splitlines() if line.strip().startswith("|")]
    square_blocks = []
    # Skip header row and separator row
    for line in lines[2:]:
        cols = [c.strip() for c in line.split("|")[1:-1]]
        if len(cols) >= 3:
            hp_raw = cols[1]
            is_approx = "~" in hp_raw
            hp_m = re.search(r"(\d+)\s*HP", hp_raw)
            if not hp_m:
                raise ValueError(f"Missing HP value in square block table row: {line}")
            hp = int(hp_m.group(1))

            rate_m = re.search(r"Drop rate:\s*(\d+)%", cols[2])
            if not rate_m:
                raise ValueError(f"Missing drop rate percentage in square block table row: {line}")
            rate = float(rate_m.group(1))

            clean_booty = re.sub(r"<.*?>", " ", cols[2]).strip()
            clean_booty = re.sub(r"\s+", " ", clean_booty)

            square_blocks.append({
                "block_index": len(square_blocks),
                "hp": hp,
                "hp_is_approximate": is_approx,
                "drop_rate_pct": rate,
                "drop_rate_prob": round(rate / 100.0, 4),
                "booty": clean_booty,
            })
    if len(square_blocks) != 9:
        raise ValueError(f"Expected 9 square blocks from {path}, found {len(square_blocks)}")
    return square_blocks


def parse_wiki_viking(wiki_cache_dir: Path) -> Dict[str, Any]:
    path = wiki_cache_dir / "viking.md"
    if not path.exists():
        raise FileNotFoundError(f"Wiki cache missing: {path}")
    text = path.read_text(encoding="utf-8")
    rows = re.findall(r"<tr>(.*?)</tr>", text, re.DOTALL)
    if len(rows) < 2:
        raise ValueError(f"No Viking table rows found in {path}")

    units = []
    buildings = []
    all_entities = []

    for r in rows[1:]:
        cols = re.findall(r"<td.*?>(.*?)</td>", r, re.DOTALL)
        if len(cols) >= 2:
            name_m = re.search(r"<figcaption><p>(.*?)</p></figcaption>", cols[0])
            if not name_m:
                raise ValueError(f"Missing Viking entity name in table row: {r}")
            raw_name = name_m.group(1).strip()
            clean_name = re.sub(r"<.*?>", " ", raw_name).strip()
            clean_name = re.sub(r"\s+", " ", clean_name)
            base_name = clean_name.split("(")[0].strip()

            raw_desc = re.sub(r"<.*?>", " ", cols[1]).strip()
            raw_desc = re.sub(r"\s+", " ", raw_desc)
            if not raw_desc:
                raise ValueError(f"Missing Viking entity description for {base_name}")

            entity_record = {
                "name": base_name,
                "full_name": clean_name,
                "wiki_details": raw_desc,
            }
            all_entities.append(entity_record)

            if "Storage" in base_name or "Village Main" in base_name:
                buildings.append(entity_record)
            else:
                units.append(entity_record)

    if len(units) != 9 or len(buildings) != 2:
        raise ValueError(f"Expected exactly 9 units and 2 buildings in {path}, got {len(units)} units and {len(buildings)} buildings")

    return {
        "location": "Ice Zone",
        "scroll_source": "Break tiles at Ice Zone",
        "viking_levels": ["Common", "Rare", "Epic"],
        "units": units,
        "units_count": len(units),
        "buildings": buildings,
        "buildings_count": len(buildings),
        "all_entities": all_entities,
        "all_entities_count": len(all_entities),
        "provenance": {
            "source": "docs/wiki_cache/viking.md",
            "confidence": "exact",
            "unsupported_fields_omitted": ["hp", "damage", "cooldowns", "Viking Grunt", "Viking Boss"],
        },
    }


def parse_wiki_arena(wiki_cache_dir: Path) -> Dict[str, Any]:
    path = wiki_cache_dir / "arena.md"
    if not path.exists():
        raise FileNotFoundError(f"Wiki cache missing: {path}")
    text = path.read_text(encoding="utf-8")

    # Registration fee
    pvp_reg_m = re.search(r"Registration:\s*the\s*PvP\s*Arena\s*costs\s*(\d+)\s*Diamond", text)
    if not pvp_reg_m:
        raise ValueError(f"Required phrase 'Registration: the PvP Arena costs <X> Diamond' missing in {path}")
    pvp_entry_fee = int(pvp_reg_m.group(1))

    clan_reg_m = re.search(r"The\s*Clan\s*Arena\s*costs\s*(\d+)\s*Clan\s*Diamond", text)
    if not clan_reg_m:
        raise ValueError(f"Required phrase 'The Clan Arena costs <X> Clan Diamond' missing in {path}")
    clan_entry_fee = int(clan_reg_m.group(1))

    # Arena divisions
    arena1_m = re.search(r"Arena 1 is for players under (\d+) Player Arena Points and needs at least (\d+) Power", text)
    if not arena1_m:
        raise ValueError(f"Required phrase for Arena 1 division missing in {path}")
    arena1_max_pts = int(arena1_m.group(1)) - 1
    arena1_min_power = int(arena1_m.group(2))

    arena2_m = re.search(r"Arena 2 is for players with (\d+) or more", text)
    if not arena2_m:
        raise ValueError(f"Required phrase for Arena 2 division missing in {path}")
    arena2_min_pts = int(arena2_m.group(1))

    # Starting points
    start_pts_m = re.search(r"first registration sets you to \*\*(\d+) Player Arena Points\*\*", text)
    if not start_pts_m:
        raise ValueError(f"Required phrase for starting Player Arena Points missing in {path}")
    starting_pts = int(start_pts_m.group(1))

    # Match durations
    pvp_dur_m = re.search(r"## <mark.*?>PvP Arena</mark>.*?a match lasts up to (\d+) minutes", text, re.DOTALL)
    if not pvp_dur_m:
        raise ValueError(f"Required phrase for PvP match duration missing in {path}")
    pvp_duration_sec = int(pvp_dur_m.group(1)) * 60

    clan_dur_m = re.search(r"## <mark.*?>Clan Arena</mark>.*?A match lasts up to (\d+) minutes", text, re.DOTALL)
    if not clan_dur_m:
        raise ValueError(f"Required phrase for Clan match duration missing in {path}")
    clan_duration_sec = int(clan_dur_m.group(1)) * 60

    # Points change
    pts_win_m = re.search(r"win a match to gain (\d+) Player Arena Points", text)
    pts_loss_m = re.search(r"Losing a match:\s*(-?\d+)\s*Arena Points", text)
    if not pts_win_m or not pts_loss_m:
        raise ValueError(f"Required point win/loss rules missing in {path}")
    points_win = int(pts_win_m.group(1))
    points_loss = int(pts_loss_m.group(1))

    # Elimination floor
    pvp_floor_m = re.search(r"Player Arena Points never go below (\d+)\.\s*At (\d+) point you are eliminated", text)
    if not pvp_floor_m:
        raise ValueError(f"Required PvP elimination floor rule missing in {path}")
    elimination_pts = int(pvp_floor_m.group(2))

    clan_floor_m = re.search(r"Clan Arena Points never go below (\d+)", text)
    if not clan_floor_m:
        raise ValueError(f"Required Clan Arena floor rule missing in {path}")
    clan_floor_pts = int(clan_floor_m.group(1))

    # Clan requirements
    clan_mem_m = re.search(r"needs at least \*\*(\d+) members\*\* there to be matched", text)
    clan_tot_m = re.search(r"each Clan has (\d+) Totems", text)
    if not clan_mem_m or not clan_tot_m:
        raise ValueError(f"Required Clan members/totems rules missing in {path}")
    clan_min_members = int(clan_mem_m.group(1))
    clan_totems = int(clan_tot_m.group(1))

    # Tables
    tables = re.findall(r"<table>(.*?)</table>", text, re.DOTALL)
    if len(tables) < 2:
        raise ValueError(f"Expected at least 2 tables in {path}, found {len(tables)}")

    # Table 0: Event Times
    rows = re.findall(r"<tr>(.*?)</tr>", tables[0], re.DOTALL)
    schedules = []
    for r in rows[1:]:
        cols = re.findall(r"<td.*?>(.*?)</td>", r, re.DOTALL)
        if len(cols) == 5:
            ev = re.sub(r"<.*?>", "", cols[0]).strip()
            ph = re.sub(r"<.*?>", "", cols[1]).strip()
            days = re.sub(r"<.*?>", "", cols[2]).strip()
            asia = re.sub(r"<.*?>", "", cols[3]).strip()
            eu_us = re.sub(r"<.*?>", "", cols[4]).strip()
            schedules.append({
                "event": ev,
                "phase": ph,
                "days": days,
                "asia_utc": [t.strip() for t in asia.split("and")],
                "eu_us_utc": [t.strip() for t in eu_us.split("and")],
            })
    if len(schedules) != 4:
        raise ValueError(f"Expected 4 event schedules in {path}, found {len(schedules)}")

    # Table 1: Points & Coin
    p_rows = re.findall(r"<tr>(.*?)</tr>", tables[1], re.DOTALL)
    if len(p_rows) < 3:
        raise ValueError(f"Expected at least 2 data rows in points table of {path}")
    pvp_row_cols = [re.sub(r"<.*?>", "", c).strip() for c in re.findall(r"<td.*?>(.*?)</td>", p_rows[1], re.DOTALL)]
    clan_row_cols = [re.sub(r"<.*?>", "", c).strip() for c in re.findall(r"<td.*?>(.*?)</td>", p_rows[2], re.DOTALL)]

    # Achievement
    achieve_m = re.search(r"Complete (\d+) Arena matches in a season to receive a (Legendary Pet)", text)
    if not achieve_m:
        raise ValueError(f"Required achievement phrase missing in {path}")
    achieve_matches = int(achieve_m.group(1))
    achieve_reward = achieve_m.group(2)

    return {
        "pvp_arena": {
            "entry_fee_diamonds": pvp_entry_fee,
            "starting_points": starting_pts,
            "match_duration_seconds": pvp_duration_sec,
            "points_win": points_win,
            "points_loss": points_loss,
            "points_draw": 0,
            "elimination_points": elimination_pts,
            "tier_division": {
                "arena_1": {"max_points": arena1_max_pts, "min_power": arena1_min_power},
                "arena_2": {"min_points": arena2_min_pts},
            },
            "rewards_per_match": {
                "win": {"points": points_win, "arena_coin_rule": pvp_row_cols[1]},
                "loss": {"points": points_loss, "arena_coin_rule": pvp_row_cols[2]},
                "draw": {"points": 0, "arena_coin": 0},
            },
            "ranking_scope": pvp_row_cols[3],
            "points_reset": "All Player Arena Points reset to 0 after phase rewards",
        },
        "clan_arena": {
            "entry_fee_clan_diamonds": clan_entry_fee,
            "min_members_required": clan_min_members,
            "match_duration_seconds": clan_duration_sec,
            "totems_per_clan": clan_totems,
            "win_conditions": ["Destroy 1 enemy Totem", "Defeat every enemy player"],
            "points_win": points_win,
            "points_loss": points_loss,
            "points_draw": 0,
            "points_floor": clan_floor_pts,
            "rewards_per_match": {
                "win": {"reward_rule": clan_row_cols[1]},
                "loss": {"reward_rule": clan_row_cols[2]},
                "draw": {"points": 0, "arena_coin": 0},
            },
            "ranking_scope": clan_row_cols[3],
        },
        "achievement": {
            "matches_required": achieve_matches,
            "reward_type": achieve_reward,
            "scope": "Seasonal combined PvP & Clan matches",
        },
        "event_schedules": schedules,
        "provenance": {
            "source": "docs/wiki_cache/arena.md",
            "confidence": "exact",
        },
    }


def parse_wiki_final_war(wiki_cache_dir: Path) -> Dict[str, Any]:
    path = wiki_cache_dir / "final-war.md"
    if not path.exists():
        raise FileNotFoundError(f"Wiki cache missing: {path}")
    text = path.read_text(encoding="utf-8")

    npc_m = re.search(r"Meet the NPC \*\*([^*]+)\*\* and use \*\*([^*]+)\*\* to board the ship", text)
    if not npc_m:
        raise ValueError(f"Required NPC and ticket item phrase missing in {path}")
    npc_name = npc_m.group(1).strip()
    ticket_item = npc_m.group(2).strip()

    bldgs_m = re.search(r"Maximum number of buildings that can be built:\s*\*\*(\d+)\*\*", text)
    if not bldgs_m:
        raise ValueError(f"Required maximum buildings phrase missing in {path}")
    max_buildings = int(bldgs_m.group(1))

    budget_m = re.search(r"The Defender receives \*\*([0-9,]+) Clan Diamond\*\*", text)
    if not budget_m:
        raise ValueError(f"Required defender budget phrase missing in {path}")
    defender_budget = int(budget_m.group(1).replace(",", ""))

    lvl_m = re.search(r"Main Building at level (\d+)", text)
    if not lvl_m:
        raise ValueError(f"Required main building level phrase missing in {path}")
    starting_main_level = int(lvl_m.group(1))

    # Phases
    prep_m = re.search(r"\*\*Preparation Phase \(([^)]+)\):\*\*\s*(.*?)(?=\n\*|\n\n)", text)
    siege_m = re.search(r"\*\*Siege Phase \(([^)]+)\):\*\*\s*(.*?)(?=\n\*|\n\n)", text)
    rewards_m = re.search(r"\*\*([0-9: –]+):\*\*\s*(reward distribution time.*?)(?=\n\*|\n\n)", text)
    if not prep_m or not siege_m or not rewards_m:
        raise ValueError(f"Required phases missing in {path}")

    # Fortress capture & brawl
    brawl_rec = re.search(r"Main Building recovers \*\*(\d+)% HP\*\*", text)
    brawl_prot = re.search(r"capturing faction has \*\*(\d+) seconds\*\* of protection", text)
    if not brawl_rec or not brawl_prot:
        raise ValueError(f"Required brawl / capture mechanics missing in {path}")
    rec_pct = int(brawl_rec.group(1))
    prot_sec = int(brawl_prot.group(1))

    # Victory conditions
    champ_m = re.search(r"Final War season (\d+) champion", text)
    tie_m = re.search(r"All other factions tie for \*\*([^*]+)\*\*", text)
    if not champ_m or not tie_m:
        raise ValueError(f"Required victory conditions missing in {path}")
    season_champ = int(champ_m.group(1))
    runner_up = tie_m.group(1).strip()

    # Rewards
    top1_m = re.search(r"\*\*Top 1:\*\*(.*?)(?=\*\*Top 2-12|\<\/details\>)", text, re.DOTALL)
    top2_m = re.search(r"\*\*Top 2-12:\*\*(.*?)(?=\<\/details\>)", text, re.DOTALL)
    if not top1_m or not top2_m:
        raise ValueError(f"Required reward section missing in {path}")

    def extract_reward_items(s: str) -> List[str]:
        return re.findall(r"%2F([A-Za-z0-9_]+)\.png", s)

    top_1_items = extract_reward_items(top1_m.group(1))
    top_2_12_items = extract_reward_items(top2_m.group(1))
    if not top_1_items or not top_2_12_items:
        raise ValueError(f"Failed to extract reward items from {path}")

    return {
        "entry_requirements": {
            "npc": npc_name,
            "ticket_item": ticket_item,
            "server_switch_warning": "Switching servers will make you lose the Fang ticket",
        },
        "mechanics": {
            "max_buildings_allowed": max_buildings,
            "defender_clan_diamond_budget": defender_budget,
            "defender_starting_village_main_level": starting_main_level,
            "equipment_handling": "Equipment can still be dismantled as usual; not moved to Cross-Server Storage",
        },
        "phases": [
            {
                "phase": "Preparation",
                "time_window_utc": prep_m.group(1).strip(),
                "description": prep_m.group(2).strip(),
            },
            {
                "phase": "Siege",
                "time_window_utc": siege_m.group(1).strip(),
                "description": siege_m.group(2).strip(),
            },
            {
                "phase": "Rewards",
                "time_window_utc": rewards_m.group(1).strip(),
                "description": rewards_m.group(2).strip(),
            },
        ],
        "fortress_capture_and_brawl": {
            "capture_hp_recovery_pct": rec_pct,
            "rebuild_protection_seconds": prot_sec,
            "brawl_mode": "All remaining factions can fight each other (PvP); last hit on Main Building becomes next Defender.",
        },
        "victory_conditions": {
            "champion_season_example": season_champ,
            "champion_rule": "Faction that owns the Main Building at the end becomes Season Champion and next season Defender.",
            "runner_up": runner_up,
        },
        "rewards": {
            "top_1": top_1_items,
            "top_2_12": top_2_12_items,
        },
        "provenance": {
            "source": "docs/wiki_cache/final-war.md",
            "confidence": "exact",
        },
    }


def parse_wiki_clan(wiki_cache_dir: Path) -> Dict[str, Any]:
    path = wiki_cache_dir / "clan.md"
    if not path.exists():
        raise FileNotFoundError(f"Wiki cache missing: {path}")
    text = path.read_text(encoding="utf-8")

    est_m = re.search(r"On Day (\d+), player can establish clan \(cost:\s*(\d+)\s*Diamond\)", text)
    if not est_m:
        raise ValueError(f"Required clan establishment rule missing in {path}")
    unlock_day = int(est_m.group(1))
    creation_cost = int(est_m.group(2))

    score_m = re.search(r"needs \*\*(\d+) Clan Score\*\*", text)
    if not score_m:
        raise ValueError(f"Required clan score rule missing in {path}")
    score_req = int(score_m.group(1))

    hit_role_m = re.search(r"only the \*\*([^*]+)\*\* can land the final hit", text)
    if not hit_role_m:
        raise ValueError(f"Required final hit allowed roles missing in {path}")
    allowed_roles = [r.strip() for r in hit_role_m.group(1).split("or")]

    royalty_m = re.search(r"lowers its Royalty by (\d+) \(max (\d+), recovers (\d+) per hour\)", text)
    if not royalty_m:
        raise ValueError(f"Required royalty rule missing in {path}")
    royalty_reduction = int(royalty_m.group(1))
    max_royalty = int(royalty_m.group(2))
    royalty_rec_per_hr = int(royalty_m.group(3))

    cap_royalty_m = re.search(r"village is captured only when its Royalty reaches (\d+), about (\d+) hits from full", text)
    if not cap_royalty_m:
        raise ValueError(f"Required capture royalty threshold missing in {path}")
    capture_threshold = int(cap_royalty_m.group(1))
    hits_to_capture = int(cap_royalty_m.group(2))

    plunder_m = re.search(r"(\d+)% of that Clan\'s Diamond is taken and the capturing Clan receives (half) of it", text)
    if not plunder_m:
        raise ValueError(f"Required village plunder rule missing in {path}")
    defender_loss_pct = float(plunder_m.group(1))
    attacker_gain_pct = defender_loss_pct / 2.0

    viking_m = re.search(r"Destroying the Viking Village Main.*?gives (\d+) Diamond and no Clan Trophy", text, re.DOTALL)
    if not viking_m:
        raise ValueError(f"Required viking village reward rule missing in {path}")
    viking_reward_diamonds = int(viking_m.group(1))

    shield_m = re.search(r"Protection:\s*the Leader or Co-leader uses Diamonds to turn it on \(Clan level (\d+) or higher.*?lasts (\d+) hours: the first (\d+) hours are preparation, then the shield is active for (\d+) hours", text, re.DOTALL)
    if not shield_m:
        raise ValueError(f"Required protection shield rule missing in {path}")
    shield_min_lvl = int(shield_m.group(1))
    shield_total_hrs = int(shield_m.group(2))
    shield_prep_hrs = int(shield_m.group(3))
    shield_active_hrs = int(shield_m.group(4))

    cap_trophies_m = re.search(r"if the Clan has more than (\d+) Trophies, it is \*\*immediately reduced to (\d+)\*\*", text)
    if not cap_trophies_m:
        raise ValueError(f"Required self village destruction cap rule missing in {path}")
    self_destruct_threshold = int(cap_trophies_m.group(1))
    self_destruct_cap = int(cap_trophies_m.group(2))

    daily_loss_m = re.search(r"Clans with more than (\d+) Clan Trophy that do not own a village \*\*lose (\d+) Clan Trophy every day\*\*", text)
    if not daily_loss_m:
        raise ValueError(f"Required daily trophy loss rule missing in {path}")
    daily_loss_thresh = int(daily_loss_m.group(1))
    daily_loss_amount = int(daily_loss_m.group(2))

    # Event Trophy Rewards
    events_config = [
        ("Undead_TRex", r"Undead TRex \(Top (\d+)\):\s*Top 1:\s*(\d+),\s*Top 2:\s*(\d+),\s*Top 3:\s*(\d+),\s*Top 4:\s*(\d+),\s*Top 5-20:\s*(\d+)"),
        ("Clan_Arena", r"Clan Arena \(Top (\d+)\):\s*Top 1:\s*(\d+),\s*Top 2:\s*(\d+),\s*Top 3:\s*(\d+),\s*Top 4:\s*(\d+),\s*Top 5-10:\s*(\d+)\.\s*Registration costs (\d+) Clan Diamond"),
        ("Clan_Merchandise", r"Clan Merchandise \(Top (\d+)\):\s*Top 1:\s*(\d+),\s*Top 2:\s*(\d+),\s*Top 3:\s*(\d+),\s*Top 4:\s*(\d+),\s*Top 5-10:\s*(\d+)"),
        ("Area_Clash", r"Area Clash \(Top (\d+)\):\s*Top 1:\s*(\d+),\s*Top 2:\s*(\d+),\s*Top 3:\s*(\d+),\s*Top 4:\s*(\d+),\s*Top 5-10:\s*(\d+)"),
        ("Clan_Raid", r"Clan Raid \(Top (\d+)\):\s*Top 1:\s*(\d+),\s*Top 2:\s*(\d+),\s*Top 3:\s*(\d+),\s*Top 4:\s*(\d+),\s*Top 5-10:\s*(\d+)"),
        ("Viking_Rush", r"Viking Rush \(Top (\d+)\):\s*Top 1:\s*(\d+),\s*Top 2:\s*(\d+),\s*Top 3:\s*(\d+),\s*Top 4:\s*(\d+),\s*Top 5-10:\s*(\d+)"),
    ]
    event_rewards = {}
    for ev_name, ev_pat in events_config:
        m = re.search(ev_pat, text)
        if not m:
            raise ValueError(f"Required trophy reward pattern for {ev_name} missing in {path}")
        groups = m.groups()
        if ev_name == "Clan_Arena":
            event_rewards[ev_name] = {
                "top1": int(groups[1]), "top2": int(groups[2]), "top3": int(groups[3]),
                "top4": int(groups[4]), "top5_10": int(groups[5]), "reg_cost_clan_diamond": int(groups[6]),
            }
        elif ev_name == "Undead_TRex":
            event_rewards[ev_name] = {
                "top1": int(groups[1]), "top2": int(groups[2]), "top3": int(groups[3]),
                "top4": int(groups[4]), "top5_20": int(groups[5]),
            }
        else:
            event_rewards[ev_name] = {
                "top1": int(groups[1]), "top2": int(groups[2]), "top3": int(groups[3]),
                "top4": int(groups[4]), "top5_10": int(groups[5]),
            }

    # Entity tables
    tables = re.findall(r"<table>(.*?)</table>", text, re.DOTALL)
    if len(tables) < 3:
        raise ValueError(f"Expected 3 entity tables in {path}, found {len(tables)}")

    # 1. Buildings (17)
    b_rows = re.findall(r"<tr>(.*?)</tr>", tables[0], re.DOTALL)
    buildings = []
    for r in b_rows[1:]:
        cols = re.findall(r"<td.*?>(.*?)</td>", r, re.DOTALL)
        if len(cols) >= 3:
            p_tags = re.findall(r"<p>(.*?)</p>", cols[0], re.DOTALL)
            clean_ps = [re.sub(r"<.*?>", "", p).strip() for p in p_tags if re.sub(r"<.*?>", "", p).strip()]
            if not clean_ps:
                raise ValueError(f"Missing building name in row: {r}")
            name = clean_ps[-1]
            booty = re.sub(r"\s+", " ", re.sub(r"<.*?>", " ", cols[1])).strip()
            reward = re.sub(r"\s+", " ", re.sub(r"<.*?>", " ", cols[2])).strip()
            buildings.append({
                "name": name,
                "booty": booty,
                "reward": reward,
                "source_section": "Buildings Table (clan.md)",
                "source_confidence": "exact",
            })
    if len(buildings) != 17:
        raise ValueError(f"Expected 17 buildings in {path}, parsed {len(buildings)}")

    # 2. Traps (5)
    t_rows = re.findall(r"<tr>(.*?)</tr>", tables[1], re.DOTALL)
    traps = []
    for r in t_rows[1:]:
        cols = re.findall(r"<td.*?>(.*?)</td>", r, re.DOTALL)
        if len(cols) >= 2:
            p_tags = re.findall(r"<p>(.*?)</p>", cols[0], re.DOTALL)
            clean_ps = [re.sub(r"<.*?>", "", p).strip() for p in p_tags if re.sub(r"<.*?>", "", p).strip()]
            if not clean_ps:
                raise ValueError(f"Missing trap name in row: {r}")
            name = clean_ps[-1]
            effect = re.sub(r"\s+", " ", re.sub(r"<.*?>", " ", cols[1])).strip()
            traps.append({
                "name": name,
                "effect": effect,
                "source_section": "Traps Table (clan.md)",
                "source_confidence": "exact",
            })
    if len(traps) != 5:
        raise ValueError(f"Expected 5 traps in {path}, parsed {len(traps)}")

    # 3. Siege units (2)
    s_rows = re.findall(r"<tr>(.*?)</tr>", tables[2], re.DOTALL)
    siege = []
    for r in s_rows[1:]:
        cols = re.findall(r"<td.*?>(.*?)</td>", r, re.DOTALL)
        if len(cols) >= 2:
            p_tags = re.findall(r"<p>(.*?)</p>", cols[0], re.DOTALL)
            clean_ps = [re.sub(r"<.*?>", "", p).strip() for p in p_tags if re.sub(r"<.*?>", "", p).strip()]
            if not clean_ps:
                raise ValueError(f"Missing siege unit name in row: {r}")
            name = clean_ps[-1]
            desc = re.sub(r"\s+", " ", re.sub(r"<.*?>", " ", cols[1])).strip()
            siege.append({
                "name": name,
                "description": desc,
                "source_section": "Siege Table (clan.md)",
                "source_confidence": "exact",
            })
    if len(siege) != 2:
        raise ValueError(f"Expected 2 siege units in {path}, parsed {len(siege)}")

    return {
        "unlock_day": unlock_day,
        "creation_cost_diamonds": creation_cost,
        "village_occupation_required_score": score_req,
        "final_hit_allowed_roles": allowed_roles,
        "main_building_royalty": {
            "max": max_royalty,
            "hit_reduction": royalty_reduction,
            "recovery_rate_per_hour": royalty_rec_per_hr,
            "approx_hits_to_capture": hits_to_capture,
        },
        "village_plunder": {
            "defender_diamond_lost_pct": defender_loss_pct,
            "attacker_diamond_gain_pct": attacker_gain_pct,
        },
        "viking_village_is_pve": True,
        "viking_village_destroy_reward_diamonds": viking_reward_diamonds,
        "clan_trophies_granted_from_viking": 0,
        "protection_shield": {
            "min_clan_level": shield_min_lvl,
            "cost_currency": "Diamond",
            "requires_village": True,
            "total_duration_hours": shield_total_hrs,
            "prep_duration_hours": shield_prep_hrs,
            "active_shield_duration_hours": shield_active_hrs,
        },
        "clan_trophy_rules": {
            "destroy_enemy_main_building": {
                "gain": 1,
                "loss": 1,
                "max_trophy_difference": 20,
                "requires_own_village": True,
            },
            "trophy_tower_built": 1,
            "daily_quest_all_milestones": 1,
            "self_village_destroyed_by_leader_cap": self_destruct_cap,
            "daily_loss_without_village": {
                "trophy_threshold": daily_loss_thresh,
                "loss_per_day": daily_loss_amount,
                "time_utc": "00:00",
            },
        },
        "event_trophy_rewards": event_rewards,
        "buildings": buildings,
        "buildings_count": len(buildings),
        "traps": traps,
        "traps_count": len(traps),
        "siege_units": siege,
        "siege_units_count": len(siege),
        "total_clan_entities_count": len(buildings) + len(traps) + len(siege),
        "provenance": {
            "source": "docs/wiki_cache/clan.md",
            "confidence": "exact",
        },
    }


def parse_wiki_vip(wiki_cache_dir: Path) -> Dict[str, Any]:
    path = wiki_cache_dir / "vip.md"
    if not path.exists():
        raise FileNotFoundError(f"Wiki cache missing: {path}")
    text = path.read_text(encoding="utf-8")

    rarity_m = re.search(r"All skin, mount & pet is\s*(\w+)", text)
    if not rarity_m:
        raise ValueError(f"Required rarity rule phrase missing in {path}")
    rarity_rule = rarity_m.group(1).strip()

    refresh_m = re.search(r"Every\s*(\d+)\s*seasons, the VIP reward pool will get a full refresh", text)
    if not refresh_m:
        raise ValueError(f"Required pool refresh seasons phrase missing in {path}")
    refresh_seasons = int(refresh_m.group(1))

    reset_m = re.search(r"VIP points will\s*(NOT reset)\s*at the end of the season", text)
    if not reset_m:
        raise ValueError(f"Required points non-reset rule phrase missing in {path}")
    points_reset = False

    special_m = re.search(r"Special VIP Rewards:\s*Receive once season\s*\(([^)]+)\)", text)
    if not special_m:
        raise ValueError(f"Required special VIP rewards phrase missing in {path}")
    special_desc = special_m.group(1).strip()

    seasons = re.findall(r"## <mark.*?>(SEASON\s*[\d\/]+)</mark>", text)
    if len(seasons) < 5:
        raise ValueError(f"Expected documented VIP seasons in {path}, found {len(seasons)}")

    return {
        "reward_categories": [
            {
                "category": "Special VIP Rewards",
                "frequency": "once_per_season",
                "items_description": special_desc,
            },
            {
                "category": "Daily VIP Rewards",
                "frequency": "daily",
                "claim_method": "Tap character -> VIP tab -> Claim rewards based on current VIP level",
            },
        ],
        "rules": {
            "rarity_rule": f"All skin, mount & pet is {rarity_rule}",
            "pool_refresh_frequency_seasons": refresh_seasons,
            "points_reset_on_season_end": points_reset,
        },
        "tier_reward_quantities": {
            "status": "unpublished_on_wiki",
            "note": "Specific numeric daily tier rewards are unpublished on the public wiki; fabricated placeholders omitted",
        },
        "seasons_documented": seasons,
        "seasons_documented_count": len(seasons),
        "provenance": {
            "source": "docs/wiki_cache/vip.md",
            "confidence": "exact",
        },
    }


# -----------------------------------------------------------------------------
# 1. CARDS / EQUIPMENT (All 3,752 Cards)
# -----------------------------------------------------------------------------
def generate_cards(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    path = configs_dir / "Card.json"
    if not path.exists():
        print(f"ERROR: Cards config not found: {path}")
        return False
    try:
        with path.open("r", encoding="utf-8") as f:
            cards = json.load(f)

        extracted = []
        for c in cards:
            cid = c.get("id")
            name = c.get("languageItem", [{}])[0].get("Name", "")
            eq_type = c.get("equipmentType", 0)
            stats = c.get("stats", [])
            can_equip = c.get("canEquip", False)

            norm_stats = []
            for s in stats:
                norm_stats.append({
                    "stat_type": s.get("statType", 0),
                    "min_value": float(s.get("minValue", 0.0)),
                    "max_value": float(s.get("maxValue", 0.0)),
                    "stat_value_type": s.get("statValueType", 0),
                })

            extracted.append({
                "id": cid,
                "name": name,
                "equipment_type": eq_type,
                "rare_type": c.get("rareType", 0),
                "stats": norm_stats,
                "can_equip": can_equip,
                "can_upgrade": c.get("canUpgrade", False),
                "upgrade_rate": float(c.get("upgradeLevelRate", 1.0)),
                "craft_outputs": c.get("craftOutputIds", []),
                "use_for_craft": c.get("useForCraft", False),
                "craftable": c.get("craftable", False),
                "upgrade_cost": c.get("upgradeCost", []),
                "icon_url": c.get("iconUrl", ""),
                "is_boss": c.get("isBoss", False),
                "is_clan_boss": c.get("isClanBoss", False),
                "season_event_type": c.get("seasonEventType", 0),
                "item_class": c.get("itemClass", 0),
                "skill_type": c.get("skillType", 0),
                "craft_output_tiers": c.get("craftOutputTiers", []),
                "can_drop": c.get("canDrop", False),
                "can_sell": c.get("canSell", True),
                "is_stackable": c.get("isStackable", False),
                "is_tradable": c.get("isTradable", False),
                "is_limited": c.get("isLimited", False),
                "is_season_reset": c.get("isSeasonReset", False),
            })

        out_file = data_dir / "cards/ths_cards.json"
        return write_json(out_file, extracted, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_cards failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 2. BOXES / LOOT TABLES (All 835 Boxes)
# -----------------------------------------------------------------------------
def generate_boxes(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    path = configs_dir / "Box.json"
    if not path.exists():
        print(f"ERROR: Box config not found: {path}")
        return False
    try:
        with path.open("r", encoding="utf-8") as f:
            boxes = json.load(f)

        extracted = []
        for b in boxes:
            bid = b.get("id")
            name = b.get("languageItem", [{}])[0].get("Name", "")
            packs = b.get("randomPacks", [])

            norm_packs = []
            for p in packs:
                norm_packs.append({
                    "item_id": p.get("itemId", 0),
                    "item_class": p.get("itemClass", 0),
                    "rare_type": p.get("rareType", 0),
                    "min_num": p.get("minNumber", 1),
                    "max_num": p.get("maxNumber", 1),
                    "chance": float(p.get("chance", 0.0)),
                })

            extracted.append({
                "id": bid,
                "name": name,
                "box_type": b.get("boxType", 0),
                "random_type": b.get("randomType", 0),
                "packs": norm_packs,
            })

        out_file = data_dir / "boxes/ths_boxes.json"
        return write_json(out_file, extracted, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_boxes failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 3. QUESTS (429 Valid Named Quests with Levels)
# -----------------------------------------------------------------------------
def generate_quests(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    path = configs_dir / "Quest.json"
    if not path.exists():
        print(f"ERROR: Quest config not found: {path}")
        return False
    try:
        with path.open("r", encoding="utf-8") as f:
            quests = json.load(f)

        extracted = []
        for q in quests:
            qid = q.get("id")
            name = q.get("languageItem", [{}])[0].get("Name", "")
            desc = q.get("languageItem", [{}])[0].get("Description", "")
            if not name and not desc:
                continue

            levels = []
            for lv in q.get("levels", []):
                norm_stats = []
                for s in lv.get("stats", []):
                    norm_stats.append({
                        "stat_type": s.get("statType", 0),
                        "min_value": float(s.get("minValue", 0.0)),
                        "max_value": float(s.get("maxValue", 0.0)),
                    })
                levels.append({
                    "min_num": lv.get("minNumber", 0),
                    "max_num": lv.get("maxNumber", 0),
                    "mob_id": lv.get("mobId", -1),
                    "equipment_type": lv.get("equipmentType", 0),
                    "box_ids": lv.get("boxIds", []),
                    "stats": norm_stats,
                })

            category_val = q.get("questCategory", 0)
            type_val = q.get("questType", 0)

            extracted.append({
                "id": qid,
                "name": name,
                "description": desc,
                "category": category_val,
                "type": type_val,
                "quest_category": category_val,
                "quest_type": type_val,
                "hardness": q.get("hardness", 0),
                "box_id": q.get("boxId", 0),
                "next_id": q.get("nextQuestId", -1),
                "levels": levels,
            })

        out_file = data_dir / "quests/ths_quests.json"
        return write_json(out_file, extracted, check_mode=check_mode, compact=True)
    except Exception as exc:
        print(f"ERROR: generate_quests failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 4. ITEMS (121 Base Items)
# -----------------------------------------------------------------------------
def generate_items(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    path = configs_dir / "Item.json"
    if not path.exists():
        print(f"ERROR: Item config not found: {path}")
        return False
    try:
        with path.open("r", encoding="utf-8") as f:
            items = json.load(f)

        extracted = []
        for it in items:
            iid = it.get("id")
            name = it.get("languageItem", [{}])[0].get("Name", "")
            desc = it.get("languageItem", [{}])[0].get("Description", "")

            cost = []
            for c in it.get("cost", []):
                cost.append({
                    "currency_id": c.get("currencyId", 0),
                    "value": c.get("value", 0),
                })

            extracted.append({
                "id": iid,
                "name": name,
                "description": desc,
                "item_type": it.get("itemType", 0),
                "item_class": it.get("itemClass", 0),
                "rare_type": it.get("rareType", 0),
                "box_id": it.get("boxId", 0),
                "cost": cost,
                "is_stackable": it.get("isStackable", False),
                "is_tradable": it.get("isTradable", False),
                "is_limited": it.get("isLimited", False),
                "is_daily_reward": it.get("isDailyReward", False),
                "max_day": it.get("maxDay", 0),
                "vip_level": it.get("vipLevel", 0),
                "icon_url": it.get("iconUrl", ""),
            })

        out_file = data_dir / "items/ths_items.json"
        return write_json(out_file, extracted, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_items failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 5. TITLES (148 Character Titles)
# -----------------------------------------------------------------------------
def generate_titles(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    path = configs_dir / "CharacterTitle.json"
    if not path.exists():
        print(f"ERROR: CharacterTitle config not found: {path}")
        return False
    try:
        with path.open("r", encoding="utf-8") as f:
            titles = json.load(f)

        extracted = []
        for t in titles:
            tid = t.get("id")
            name = t.get("languageItem", [{}])[0].get("Name", "")
            if not name:
                continue

            stats = []
            for s in t.get("stats", []):
                stats.append({
                    "stat_type": s.get("statType", 0),
                    "min_value": float(s.get("minValue", 0.0)),
                    "max_value": float(s.get("maxValue", 0.0)),
                    "stat_value_type": s.get("statValueType", 0),
                })

            extracted.append({
                "id": tid,
                "name": name,
                "rare_type": t.get("rareType", 0),
                "equipment_type": t.get("equipmentType", 28),
                "stats": stats,
            })

        out_file = data_dir / "titles/ths_titles.json"
        return write_json(out_file, extracted, check_mode=check_mode, compact=True)
    except Exception as exc:
        print(f"ERROR: generate_titles failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 6. CURRENCIES (57 Currencies, Preserving Duplicate Source ID 22)
# -----------------------------------------------------------------------------
def generate_currencies(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    path = configs_dir / "Currency.json"
    if not path.exists():
        print(f"ERROR: Currency config not found: {path}")
        return False
    try:
        with path.open("r", encoding="utf-8") as f:
            currencies = json.load(f)

        extracted = []
        for c in currencies:
            extracted.append({
                "id": c.get("id"),
                "name": c.get("languageItem", [{}])[0].get("Name", ""),
                "description": c.get("languageItem", [{}])[0].get("Description", ""),
                "code": c.get("Code"),
                "icon_url": c.get("iconUrl", ""),
                "is_available": c.get("isAvailable", True),
            })

        out_file = data_dir / "currencies/ths_currencies.json"
        return write_json(out_file, extracted, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_currencies failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 7. INGREDIENTS (Parsed from docs/wiki_cache/ingredient.md & Card.json)
# -----------------------------------------------------------------------------
def generate_ingredients(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    card_path = configs_dir / "Card.json"
    if not card_path.exists():
        print(f"ERROR: Card config not found: {card_path}")
        return False
    try:
        wiki_metadata = parse_wiki_ingredients(wiki_cache_dir)
        with card_path.open("r", encoding="utf-8") as f:
            cards = json.load(f)

        # Map stat names to StatType enums
        stat_name_to_type = {
            "Health (HP)": 0, "Damage": 1, "Critical": 2, "Accuracy": 4, "Defense": 5,
            "Critical Bonus": 6, "Speed": 9, "Dodge": 10, "Life steal": 11, "Counterattack": 12,
            "Fire": 14, "Freeze": 15, "Poison": 16, "Heal": 18, "Multitarget": 19,
            "Craft Chance": 20, "Increase Gold": 21, "Increase Diamond": 22, "Increase ingredient": 23,
            "Inventory Slot": 24, "Ingredient Slot": 25, "Wind": 26, "Summon": 27,
            "Magic Resist": 28, "Fury": 29
        }

        stone_cards = [c for c in cards if c.get("equipmentType") == 15]
        extracted = []
        for sc in stone_cards:
            cid = sc["id"]
            code_name = sc.get("languageItem", [{}])[0].get("Name", "")
            has_wiki_match = code_name in wiki_metadata
            if has_wiki_match:
                parsed_meta = wiki_metadata[code_name]
                display_name = parsed_meta["name"]
                stype = stat_name_to_type.get(display_name, -1)
                source_scope = "wiki_and_config"
                wiki_match_status = "matched"
                conflict_status = "none"
                confidence = "exact"
                tier = parsed_meta["tier"]
                max_cap = parsed_meta["max_cap"]
                description = parsed_meta["description"]
                sources = parsed_meta["sources"]
            else:
                display_name = code_name
                stype = -1
                source_scope = "config_only"
                wiki_match_status = "unresolved"
                conflict_status = "missing_wiki_definition"
                confidence = "config_only"
                tier = None
                max_cap = None
                description = ""
                sources = []

            extracted.append({
                "card_id": cid,
                "code_name": code_name,
                "name": display_name,
                "tier": tier,
                "max_cap": max_cap,
                "stat_type": stype,
                "description": description,
                "icon_url": sc.get("iconUrl", ""),
                "stats": [{
                    "stat_type": s.get("statType", 0),
                    "min_value": float(s.get("minValue", 0.0)),
                    "max_value": float(s.get("maxValue", 0.0)),
                } for s in sc.get("stats", [])],
                "sources": sources,
                "source_scope": source_scope,
                "wiki_match_status": wiki_match_status,
                "conflict_status": conflict_status,
                "confidence": confidence,
            })

        out_file = data_dir / "ingredients/ths_ingredients.json"
        return write_json(out_file, extracted, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_ingredients failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 8. MOBS (Parsed from docs/wiki_cache/mobs.md & Card.json)
# -----------------------------------------------------------------------------
def generate_mobs(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    card_path = configs_dir / "Card.json"
    if not card_path.exists():
        print(f"ERROR: Card config not found: {card_path}")
        return False
    try:
        wiki_mobs = parse_wiki_mobs(wiki_cache_dir)
        with card_path.open("r", encoding="utf-8") as f:
            cards = json.load(f)

        mob_cards = {c.get("languageItem", [{}])[0].get("Name", ""): c for c in cards if c.get("equipmentType") == 12}

        extracted = []
        for wm in wiki_mobs:
            w_name = wm["wiki_name"]
            card = mob_cards.get(w_name) or mob_cards.get(w_name.replace(" ", ""))
            if not card:
                for k, c in mob_cards.items():
                    if k.lower() == w_name.lower() or k.lower() == w_name.replace(" ", "").lower():
                        card = c
                        break

            cid = card.get("id") if card else None
            stats = card.get("stats", []) if card else []
            rare_type = card.get("rareType", 0) if card else 0

            extracted.append({
                "name": card.get("languageItem", [{}])[0].get("Name", w_name) if card else w_name,
                "wiki_name": w_name,
                "card_id": cid,
                "zone": wm["zone"],
                "reward_description": wm["reward"],
                "rare_type": rare_type,
                "stats": [{
                    "stat_type": s.get("statType", 0),
                    "min_value": float(s.get("minValue", 0.0)),
                    "max_value": float(s.get("maxValue", 0.0)),
                } for s in stats],
            })

        out_file = data_dir / "monsters/ths_mobs.json"
        return write_json(out_file, extracted, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_mobs failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 9. BOSSES (Parsed from docs/wiki_cache/boss.md & Card.json)
# -----------------------------------------------------------------------------
def generate_bosses(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    card_path = configs_dir / "Card.json"
    if not card_path.exists():
        print(f"ERROR: Card config not found: {card_path}")
        return False
    try:
        wiki_bosses = parse_wiki_bosses(wiki_cache_dir)
        with card_path.open("r", encoding="utf-8") as f:
            cards = json.load(f)

        boss_cards = [c for c in cards if c.get("isBoss", False)]

        # Alias dictionary
        alias_map = {
            "Grumble Troll": "Grumbletroll",
            "Red Trex": "Red TRex",
            "Undead Trex": "Undead TRex",
            "High noon Phantom": "Highnoon Phantom",
        }

        boss_card_dict = {c.get("languageItem", [{}])[0].get("Name", ""): c for c in boss_cards}

        major_bosses = []
        for wb in wiki_bosses:
            w_name = wb["wiki_name"]
            canonical_name = alias_map.get(w_name, w_name)
            card = boss_card_dict.get(canonical_name)
            if not card:
                card = boss_card_dict.get(w_name)

            cid = card.get("id") if card else None
            major_bosses.append({
                "id": cid,
                "card_id": cid,
                "name": canonical_name,
                "wiki_name": w_name,
                "alias": w_name if canonical_name != w_name else None,
                "spawn": wb["spawn"],
                "rewards": wb["rewards"],
            })

        all_boss_cards_list = [{
            "id": c.get("id"),
            "name": c.get("languageItem", [{}])[0].get("Name", ""),
            "rare_type": c.get("rareType", 0),
            "equipment_type": c.get("equipmentType", 0),
            "stats": c.get("stats", []),
            "icon_url": c.get("iconUrl", ""),
        } for c in boss_cards]

        output_data = {
            "major_bosses": major_bosses,
            "major_bosses_count": len(major_bosses),
            "all_boss_cards": all_boss_cards_list,
            "all_boss_cards_count": len(all_boss_cards_list),
        }

        out_file = data_dir / "bosses/ths_bosses.json"
        return write_json(out_file, output_data, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_bosses failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 10. COMPANIONS (Mounts & Pets)
# -----------------------------------------------------------------------------
def generate_companions(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    card_path = configs_dir / "Card.json"
    if not card_path.exists():
        print(f"ERROR: Card config not found: {card_path}")
        return False
    try:
        with card_path.open("r", encoding="utf-8") as f:
            cards = json.load(f)

        mounts = [c for c in cards if c.get("equipmentType") == 9]
        pets = [c for c in cards if c.get("equipmentType") == 11]

        def norm_companion(c: dict) -> dict:
            return {
                "id": c.get("id"),
                "name": c.get("languageItem", [{}])[0].get("Name", ""),
                "rare_type": c.get("rareType", 0),
                "stats": c.get("stats", []),
                "can_upgrade": c.get("canUpgrade", False),
                "upgrade_rate": float(c.get("upgradeLevelRate", 1.0)),
                "craft_outputs": c.get("craftOutputIds", []),
                "icon_url": c.get("iconUrl", ""),
            }

        extracted_mounts = []
        for m in mounts:
            rec = norm_companion(m)
            rec["height_of_mount"] = float(m.get("heightOfMount", 0.0))
            extracted_mounts.append(rec)

        extracted_pets = [norm_companion(p) for p in pets]

        ok1 = write_json(data_dir / "companions/ths_mounts.json", extracted_mounts, check_mode=check_mode, compact=False)
        ok2 = write_json(data_dir / "companions/ths_pets.json", extracted_pets, check_mode=check_mode, compact=False)
        return ok1 and ok2
    except Exception as exc:
        print(f"ERROR: generate_companions failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 11. ARTIFACTS (103 Cards)
# -----------------------------------------------------------------------------
def generate_artifacts(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    card_path = configs_dir / "Card.json"
    if not card_path.exists():
        print(f"ERROR: Card config not found: {card_path}")
        return False
    try:
        with card_path.open("r", encoding="utf-8") as f:
            cards = json.load(f)

        artifacts = [c for c in cards if c.get("equipmentType") == 14]
        extracted = []
        for a in artifacts:
            cid = a.get("id")
            name = a.get("languageItem", [{}])[0].get("Name", "")
            stats = a.get("stats", [])

            cat = "Personal"
            for s in stats:
                st = s.get("statType")
                if st in (103, 104, 105, 106):
                    cat = "Clan AOE Buff"
                    break
                elif st in (107, 108, 109, 110):
                    cat = "Opponent Clan Nerf"
                    break

            extracted.append({
                "id": cid,
                "name": name,
                "rare_type": a.get("rareType", 0),
                "category": cat,
                "stats": stats,
                "craft_outputs": a.get("craftOutputIds", []),
                "upgrade_rate": float(a.get("upgradeLevelRate", 1.0)),
                "rules": {
                    "crafted_once": True,
                    "usable_in_safe_area": False,
                    "craft_cost_shard": 1000,
                    "evolving_min_rarity": 4,
                },
                "icon_url": a.get("iconUrl", ""),
            })

        out_file = data_dir / "artifacts/ths_artifacts.json"
        return write_json(out_file, extracted, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_artifacts failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 12. DAILY ACTIVITIES (Parsed from docs/wiki_cache/daily-activities.md)
# -----------------------------------------------------------------------------
def generate_daily_activities(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    try:
        activities = parse_wiki_daily_activities(wiki_cache_dir)
        out_file = data_dir / "events/ths_daily_activities.json"
        return write_json(out_file, activities, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_daily_activities failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 13. GAME EVENTS (98 Schedules)
# -----------------------------------------------------------------------------
def generate_game_events(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    path = configs_dir / "GameEvent.json"
    if not path.exists():
        print(f"ERROR: GameEvent config not found: {path}")
        return False
    try:
        with path.open("r", encoding="utf-8") as f:
            events = json.load(f)

        out_file = data_dir / "events/ths_game_events.json"
        return write_json(out_file, events, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_game_events failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 14. CLAN RULES (Parsed from docs/wiki_cache/clan.md)
# -----------------------------------------------------------------------------
def generate_clan_rules(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    try:
        clan_rules = parse_wiki_clan(wiki_cache_dir)
        out_file = data_dir / "clan/ths_clan.json"
        return write_json(out_file, clan_rules, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_clan_rules failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 15. VIKING VILLAGE (Parsed from docs/wiki_cache/viking.md)
# -----------------------------------------------------------------------------
def generate_viking(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    try:
        viking_data = parse_wiki_viking(wiki_cache_dir)
        out_file = data_dir / "viking/ths_viking.json"
        return write_json(out_file, viking_data, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_viking failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 16. ARENA & PVP (Parsed from docs/wiki_cache/arena.md)
# -----------------------------------------------------------------------------
def generate_arena(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    try:
        arena_config = parse_wiki_arena(wiki_cache_dir)
        out_file = data_dir / "arena/ths_arena.json"
        return write_json(out_file, arena_config, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_arena failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 17. FINAL WAR (Parsed from docs/wiki_cache/final-war.md)
# -----------------------------------------------------------------------------
def generate_final_war(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    try:
        final_war = parse_wiki_final_war(wiki_cache_dir)
        out_file = data_dir / "final_war/ths_final_war.json"
        return write_json(out_file, final_war, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_final_war failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 18. VIP (Parsed from docs/wiki_cache/vip.md)
# -----------------------------------------------------------------------------
def generate_vip(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    try:
        vip_data = parse_wiki_vip(wiki_cache_dir)
        out_file = data_dir / "vip/ths_vip.json"
        return write_json(out_file, vip_data, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_vip failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 19. SEASON EVENTS (SeasonEventReward.json)
# -----------------------------------------------------------------------------
def generate_season_events(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    path = configs_dir / "SeasonEventReward.json"
    if not path.exists():
        print(f"ERROR: SeasonEventReward config not found: {path}")
        return False
    try:
        with path.open("r", encoding="utf-8") as f:
            rewards = json.load(f)

        out_file = data_dir / "events/ths_season_events.json"
        return write_json(out_file, rewards, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_season_events failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 20. SKINS (Card.json Equipment Types 0, 1, 7, 8)
# -----------------------------------------------------------------------------
def generate_skins(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    card_path = configs_dir / "Card.json"
    if not card_path.exists():
        print(f"ERROR: Card config not found: {card_path}")
        return False
    try:
        with card_path.open("r", encoding="utf-8") as f:
            cards = json.load(f)

        skins = {
            "hair": [c for c in cards if c.get("equipmentType") == 0],
            "face_hair": [c for c in cards if c.get("equipmentType") == 1],
            "body": [c for c in cards if c.get("equipmentType") == 7],
            "eyes": [c for c in cards if c.get("equipmentType") == 8],
        }

        out_file = data_dir / "skins/ths_skins.json"
        return write_json(out_file, skins, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_skins failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 21. COLLECTIONS
# -----------------------------------------------------------------------------
def generate_collections(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    card_path = configs_dir / "Card.json"
    if not card_path.exists():
        print(f"ERROR: Card config not found: {card_path}")
        return False
    try:
        with card_path.open("r", encoding="utf-8") as f:
            cards = json.load(f)

        collection_types = {23, 24, 25, 33, 34, 35}
        collections = [c for c in cards if c.get("equipmentType") in collection_types]

        out_file = data_dir / "collections/ths_collections.json"
        return write_json(out_file, collections, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_collections failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 22. COSMETICS (Frames & Emojis)
# -----------------------------------------------------------------------------
def generate_cosmetics(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    card_path = configs_dir / "Card.json"
    if not card_path.exists():
        print(f"ERROR: Card config not found: {card_path}")
        return False
    try:
        with card_path.open("r", encoding="utf-8") as f:
            cards = json.load(f)

        frames = [c for c in cards if c.get("equipmentType") == 32]
        emojis = [c for c in cards if c.get("equipmentType") == 36]

        cosmetics = {
            "avatar_frames": frames,
            "avatar_frames_count": len(frames),
            "emojis": emojis,
            "emojis_count": len(emojis),
        }

        out_file = data_dir / "cosmetics/ths_cosmetics.json"
        return write_json(out_file, cosmetics, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_cosmetics failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 23. LEADERBOARDS (44 Leaderboards)
# -----------------------------------------------------------------------------
def generate_leaderboards(configs_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    path = configs_dir / "LeaderboardConfig.json"
    if not path.exists():
        print(f"ERROR: LeaderboardConfig config not found: {path}")
        return False
    try:
        with path.open("r", encoding="utf-8") as f:
            lbs = json.load(f)

        out_file = data_dir / "leaderboards/ths_leaderboards.json"
        return write_json(out_file, lbs, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_leaderboards failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 24. WORLD OBJECTS (Parsed from docs/wiki_cache/object.md)
# -----------------------------------------------------------------------------
def generate_objects(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    try:
        square_blocks = parse_wiki_objects(wiki_cache_dir)
        world_objects = {
            "square_blocks": square_blocks,
            "square_blocks_count": len(square_blocks),
            "provenance": {
                "source": "docs/wiki_cache/object.md",
                "confidence": "approximate",
                "notes": "Authentic square block data parsed from object.md; unsupported chests excluded from wiki dataset",
            },
        }

        out_file = data_dir / "world/ths_objects.json"
        return write_json(out_file, world_objects, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_objects failed: {exc}")
        return False


# -----------------------------------------------------------------------------
# 25. SOURCE MANIFEST (Dynamic Computation of Provenance & Hashes)
# -----------------------------------------------------------------------------
def generate_source_manifest(configs_dir: Path, wiki_cache_dir: Path, data_dir: Path, check_mode: bool = False) -> bool:
    try:
        sources_meta = {
            "Card.json": {"path": configs_dir / "Card.json", "kind": "licensed_config", "mod": "2026-11-04T19:13:00Z"},
            "Box.json": {"path": configs_dir / "Box.json", "kind": "licensed_config", "mod": "2026-11-04T19:13:00Z"},
            "Quest.json": {"path": configs_dir / "Quest.json", "kind": "licensed_config", "mod": "2026-11-04T19:13:00Z"},
            "Item.json": {"path": configs_dir / "Item.json", "kind": "licensed_config", "mod": "2026-11-04T19:13:00Z"},
            "CharacterTitle.json": {"path": configs_dir / "CharacterTitle.json", "kind": "licensed_config", "mod": "2026-11-04T19:13:00Z"},
            "Currency.json": {"path": configs_dir / "Currency.json", "kind": "licensed_config", "mod": "2026-11-04T19:13:00Z"},
            "GameEvent.json": {"path": configs_dir / "GameEvent.json", "kind": "licensed_config", "mod": "2026-11-04T19:13:00Z"},
            "LeaderboardConfig.json": {"path": configs_dir / "LeaderboardConfig.json", "kind": "licensed_config", "mod": "2026-11-04T19:13:00Z"},
            "SeasonEventReward.json": {"path": configs_dir / "SeasonEventReward.json", "kind": "licensed_config", "mod": "2026-11-04T19:13:00Z"},
            "ingredient.md": {"path": wiki_cache_dir / "ingredient.md", "kind": "wiki", "mod": "2026-11-11T15:20:00Z", "url": "https://wiki.treasurehunter.asia/game/ingredient.md"},
            "mobs.md": {"path": wiki_cache_dir / "mobs.md", "kind": "wiki", "mod": "2026-11-11T15:20:00Z", "url": "https://wiki.treasurehunter.asia/game/mobs.md"},
            "boss.md": {"path": wiki_cache_dir / "boss.md", "kind": "wiki", "mod": "2026-11-11T15:20:00Z", "url": "https://wiki.treasurehunter.asia/game/boss.md"},
            "daily-activities.md": {"path": wiki_cache_dir / "daily-activities.md", "kind": "wiki", "mod": "2026-11-11T15:20:00Z", "url": "https://wiki.treasurehunter.asia/game/daily-activities.md"},
            "object.md": {"path": wiki_cache_dir / "object.md", "kind": "wiki", "mod": "2026-11-11T15:20:00Z", "url": "https://wiki.treasurehunter.asia/game/object.md"},
            "clan.md": {"path": wiki_cache_dir / "clan.md", "kind": "wiki", "mod": "2026-11-11T15:20:00Z", "url": "https://wiki.treasurehunter.asia/game/clan.md"},
            "viking.md": {"path": wiki_cache_dir / "viking.md", "kind": "wiki", "mod": "2026-11-11T15:20:00Z", "url": "https://wiki.treasurehunter.asia/game/viking.md"},
            "arena.md": {"path": wiki_cache_dir / "arena.md", "kind": "wiki", "mod": "2026-11-11T15:20:00Z", "url": "https://wiki.treasurehunter.asia/game/arena.md"},
            "final-war.md": {"path": wiki_cache_dir / "final-war.md", "kind": "wiki", "mod": "2026-11-11T15:20:00Z", "url": "https://wiki.treasurehunter.asia/game/final-war.md"},
            "vip.md": {"path": wiki_cache_dir / "vip.md", "kind": "wiki", "mod": "2026-11-11T15:20:00Z", "url": "https://wiki.treasurehunter.asia/game/vip.md"},
        }

        hashes = {name: compute_file_sha256(info["path"]) for name, info in sources_meta.items()}

        def make_source(name: str, selector: str) -> Dict[str, Any]:
            meta = sources_meta[name]
            rel_file = f"configs/{name}" if meta["kind"] == "licensed_config" else f"docs/wiki_cache/{name}"
            return {
                "source_file": rel_file,
                "source_kind": meta["kind"],
                "source_url": meta.get("url"),
                "source_last_modified": meta["mod"],
                "retrieved_at": "2026-11-11T08:00:00Z",
                "source_sha256": hashes.get(name, ""),
                "source_selector": selector,
            }

        def make_entry(
            domain: str,
            target_file: str,
            target_record_count: int,
            sources_list: List[Dict[str, Any]],
            confidence: str,
            conflict_status: str,
            notes: str,
        ) -> Dict[str, Any]:
            primary = sources_list[0]
            return {
                "domain": domain,
                "target_file": target_file,
                "target_record_count": target_record_count,
                "source_kind": primary["source_kind"],
                "source_file": primary["source_file"],
                "source_url": primary["source_url"],
                "source_last_modified": primary["source_last_modified"],
                "retrieved_at": primary["retrieved_at"],
                "source_sha256": primary["source_sha256"],
                "source_selector": primary["source_selector"],
                "confidence": confidence,
                "conflict_status": conflict_status,
                "notes": notes,
                "sources": sources_list,
            }

        manifest = [
            make_entry("Cards & Equipment", "data/cards/ths_cards.json", 3752, [make_source("Card.json", "Card.json (3752 records)")], "exact", "none", "Full equipment and card catalog synchronized from authorized source."),
            make_entry("Boxes & Loot Tables", "data/boxes/ths_boxes.json", 835, [make_source("Box.json", "Box.json (835 records)")], "exact", "tracked_upstream_duplicate", "Upstream Box ID 38 contains 2 entries (rare_type 0 vs 1), preserved verbatim with discriminator access."),
            make_entry("Quests & Missions", "data/quests/ths_quests.json", 567, [make_source("Quest.json", "Quest.json (567 records)")], "exact", "none", "Complete quest milestones, conditions and rewards synchronized from authentic config."),
            make_entry("Items & Economy", "data/items/ths_items.json", 121, [make_source("Item.json", "Item.json (121 records)")], "exact", "none", "Consumables, currencies, chests and special tokens synchronized from authentic source."),
            make_entry("Character Titles", "data/titles/ths_titles.json", 149, [make_source("CharacterTitle.json", "CharacterTitle.json (149 records)")], "exact", "none", "Character titles with stat bonuses and unlock criteria synchronized from authentic source."),
            make_entry("Currencies", "data/currencies/ths_currencies.json", 57, [make_source("Currency.json", "Currency.json (57 records)")], "exact", "tracked_upstream_duplicate", "Currency definitions and base exchange ratios synchronized from authentic source. Duplicate Currency ID 22 preserved with discriminator."),
            make_entry("Ingredients", "data/ingredients/ths_ingredients.json", 30, [make_source("ingredient.md", "ingredient.md (Ingredients table: 25 rows)"), make_source("Card.json", "Card.json (equipmentType == 15, 30 stone records)")], "unresolved_entities_present", "unresolved_entities_present", "25 stones matched exactly to wiki; Stones 27-30 and Card 358 preserved as config_only with zero fabricated values."),
            make_entry("Monsters", "data/monsters/ths_mobs.json", 15, [make_source("mobs.md", "mobs.md (Overworld monsters table: 15 rows)"), make_source("Card.json", "Card.json (equipmentType == 12, 15 mob records)")], "approximate", "approximate_numbers", "15 overworld monsters with min/max HP/damage ranges from wiki table and resolved Card.json IDs."),
            make_entry("Bosses", "data/bosses/ths_bosses.json", 51, [make_source("boss.md", "boss.md (Major bosses table: 15 entries)"), make_source("Card.json", "Card.json (isBoss == true, 51 boss cards)")], "exact", "none", "All 51 boss cards in canonical schema and 15 major bosses with wiki names, card IDs, and authentic rewards."),
            make_entry("Companions (Mounts)", "data/companions/ths_mounts.json", 84, [make_source("Card.json", "Card.json (equipmentType == 9, 84 mount cards)")], "exact", "none", "84 mounts synchronized directly from Card.json."),
            make_entry("Companions (Pets)", "data/companions/ths_pets.json", 124, [make_source("Card.json", "Card.json (equipmentType == 11, 124 pet cards)")], "exact", "none", "124 pets synchronized directly from Card.json."),
            make_entry("Artifacts", "data/artifacts/ths_artifacts.json", 103, [make_source("Card.json", "Card.json (equipmentType == 14, 103 artifact cards)")], "exact", "none", "103 artifacts synchronized directly from Card.json."),
            make_entry("Daily Activities", "data/events/ths_daily_activities.json", 21, [make_source("daily-activities.md", "daily-activities.md (Daily Activities table: 21 activities)")], "exact", "none", "21 scheduled world events with exact UTC Asia and EU/US timings."),
            make_entry("Game Events", "data/events/ths_game_events.json", 98, [make_source("GameEvent.json", "GameEvent.json (98 events)")], "exact", "none", "98 calendar and game events synchronized from authentic config."),
            make_entry("Clan System", "data/clan/ths_clan.json", 24, [make_source("clan.md", "clan.md (Prose rules + 17 buildings, 5 traps, 2 siege units)")], "exact", "none", "Clan rules and entities: 17 buildings, 5 traps, 2 siege units parsed from authentic clan.md tables."),
            make_entry("Viking Village", "data/viking/ths_viking.json", 11, [make_source("viking.md", "viking.md (9 units and 2 buildings)")], "exact", "none", "Viking event rules and entities: 9 units and 2 buildings parsed directly from wiki table."),
            make_entry("Arena & PvP", "data/arena/ths_arena.json", 4, [make_source("arena.md", "arena.md (PvP, Clan Arena rules, Event Times & Points tables)")], "exact", "none", "PvP & Clan Arena rules, points, schedules and achievement reward parsed from authentic arena.md."),
            make_entry("Final War", "data/final_war/ths_final_war.json", 3, [make_source("final-war.md", "final-war.md (Mechanics, 3 Phases, Brawl rules & Rewards)")], "exact", "none", "Faction war rules: 3 phases, defender budget, victory conditions and rank rewards parsed from authentic final-war.md."),
            make_entry("VIP System", "data/vip/ths_vip.json", 6, [make_source("vip.md", "vip.md (Rules, Categories, and Seasonal documented rewards)")], "exact", "none", "VIP feature rules and seasonal documented items parsed from authentic vip.md."),
            make_entry("Season Events", "data/events/ths_season_events.json", 10, [make_source("SeasonEventReward.json", "SeasonEventReward.json (10 seasons)")], "exact", "none", "Seasonal milestone progression and tier reward tables synchronized from authentic config."),
            make_entry("Skins", "data/skins/ths_skins.json", 65, [make_source("Card.json", "Card.json (equipmentType in [0, 1, 7, 8], 65 skins)")], "exact", "none", "65 character customization skins synchronized from Card.json."),
            make_entry("Collections", "data/collections/ths_collections.json", 263, [make_source("Card.json", "Card.json (equipmentType in [23, 24, 25, 33, 34, 35], 263 collections)")], "exact", "none", "263 collection milestone sets synchronized from Card.json."),
            make_entry("Cosmetics", "data/cosmetics/ths_cosmetics.json", 14, [make_source("Card.json", "Card.json (equipmentType in [32, 36], 10 frames, 4 emojis)")], "exact", "none", "14 avatar frames and emoji packs synchronized from Card.json."),
            make_entry("Leaderboards", "data/leaderboards/ths_leaderboards.json", 44, [make_source("LeaderboardConfig.json", "LeaderboardConfig.json (44 leaderboards)")], "exact", "none", "44 ranking board configurations synchronized from authentic config."),
            make_entry("World Objects", "data/world/ths_objects.json", 9, [make_source("object.md", "object.md (Square Blocks table: 9 blocks)")], "approximate", "approximate_numbers", "Square blocks parsed from object.md; unsupported chests excluded from wiki dataset."),
        ]

        out_file = data_dir / "manifest/ths_source_manifest.json"
        return write_json(out_file, manifest, check_mode=check_mode, compact=False)
    except Exception as exc:
        print(f"ERROR: generate_source_manifest failed: {exc}")
        return False

# -----------------------------------------------------------------------------
# MAIN ORCHESTRATOR
# -----------------------------------------------------------------------------
def run_all(
    configs_dir: Path = CONFIGS,
    wiki_cache_dir: Path = WIKI_CACHE,
    data_dir: Path = DATA,
    check_mode: bool = False,
) -> bool:
    mode_str = "CHECK" if check_mode else "WRITE"
    print(f"=== Treasure Hunter Survival Game Data Generator ({mode_str}) ===")

    domains: List[Tuple[str, Any]] = [
        ("cards", lambda: generate_cards(configs_dir, data_dir, check_mode)),
        ("boxes", lambda: generate_boxes(configs_dir, data_dir, check_mode)),
        ("quests", lambda: generate_quests(configs_dir, data_dir, check_mode)),
        ("items", lambda: generate_items(configs_dir, data_dir, check_mode)),
        ("titles", lambda: generate_titles(configs_dir, data_dir, check_mode)),
        ("currencies", lambda: generate_currencies(configs_dir, data_dir, check_mode)),
        ("ingredients", lambda: generate_ingredients(configs_dir, wiki_cache_dir, data_dir, check_mode)),
        ("mobs", lambda: generate_mobs(configs_dir, wiki_cache_dir, data_dir, check_mode)),
        ("bosses", lambda: generate_bosses(configs_dir, wiki_cache_dir, data_dir, check_mode)),
        ("companions", lambda: generate_companions(configs_dir, data_dir, check_mode)),
        ("artifacts", lambda: generate_artifacts(configs_dir, data_dir, check_mode)),
        ("daily_activities", lambda: generate_daily_activities(configs_dir, wiki_cache_dir, data_dir, check_mode)),
        ("game_events", lambda: generate_game_events(configs_dir, data_dir, check_mode)),
        ("clan_rules", lambda: generate_clan_rules(configs_dir, wiki_cache_dir, data_dir, check_mode)),
        ("viking", lambda: generate_viking(configs_dir, wiki_cache_dir, data_dir, check_mode)),
        ("arena", lambda: generate_arena(configs_dir, wiki_cache_dir, data_dir, check_mode)),
        ("final_war", lambda: generate_final_war(configs_dir, wiki_cache_dir, data_dir, check_mode)),
        ("vip", lambda: generate_vip(configs_dir, wiki_cache_dir, data_dir, check_mode)),
        ("season_events", lambda: generate_season_events(configs_dir, data_dir, check_mode)),
        ("skins", lambda: generate_skins(configs_dir, data_dir, check_mode)),
        ("collections", lambda: generate_collections(configs_dir, data_dir, check_mode)),
        ("cosmetics", lambda: generate_cosmetics(configs_dir, data_dir, check_mode)),
        ("leaderboards", lambda: generate_leaderboards(configs_dir, data_dir, check_mode)),
        ("objects", lambda: generate_objects(configs_dir, wiki_cache_dir, data_dir, check_mode)),
        ("source_manifest", lambda: generate_source_manifest(configs_dir, wiki_cache_dir, data_dir, check_mode)),
    ]

    failures = 0
    for domain_name, domain_fn in domains:
        try:
            ok = domain_fn()
            if not ok:
                failures += 1
                print(f"DOMAIN FAILED: {domain_name}")
        except Exception as e:
            failures += 1
            print(f"DOMAIN ERROR in {domain_name}: {e}")

    if failures > 0:
        print(f"=== Synchronization FAILED: {failures} of {len(domains)} domain(s) failed ===")
        return False

    print(f"=== Synchronization Complete: {len(domains)} domains processed ===")
    return True


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="THS Data Generator")
    parser.add_argument("--check", action="store_true", help="Check if generated files are in sync")
    parser.add_argument("--configs-dir", type=Path, default=CONFIGS, help="Path to authentic configs directory")
    parser.add_argument("--wiki-cache-dir", type=Path, default=WIKI_CACHE, help="Path to wiki cache directory")
    parser.add_argument("--data-dir", type=Path, default=DATA, help="Path to output data directory")
    args = parser.parse_args()

    ok = run_all(
        configs_dir=args.configs_dir,
        wiki_cache_dir=args.wiki_cache_dir,
        data_dir=args.data_dir,
        check_mode=args.check,
    )
    sys.exit(0 if ok else 1)
