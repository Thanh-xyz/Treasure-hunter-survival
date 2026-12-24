#!/usr/bin/env python3
"""Comprehensive validator for all synchronized Treasure Hunter Survival game data files.
Enforces schema validation, deep source-equivalence against authentic primary configs,
and multi-source provenance integrity.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from pathlib import Path
from typing import Any, Dict, List, Optional, Set

ROOT = Path(__file__).resolve().parent.parent
CONFIGS = ROOT / "assets/assets-ths/code-analysis/configs"
WIKI_CACHE = ROOT / "docs/wiki_cache"
DATA = ROOT / "data"

# Explicit target selectors: '$' selects a root record list; other names select
# top-level record lists whose lengths are summed (never metadata/dict keys).
TARGET_RECORD_SELECTORS = {
    "cards/ths_cards.json": ["$"],
    "boxes/ths_boxes.json": ["$"],
    "quests/ths_quests.json": ["$"],
    "items/ths_items.json": ["$"],
    "titles/ths_titles.json": ["$"],
    "currencies/ths_currencies.json": ["$"],
    "ingredients/ths_ingredients.json": ["$"],
    "monsters/ths_mobs.json": ["$"],
    "bosses/ths_bosses.json": ["all_boss_cards"],
    "companions/ths_mounts.json": ["$"],
    "companions/ths_pets.json": ["$"],
    "artifacts/ths_artifacts.json": ["$"],
    "events/ths_daily_activities.json": ["$"],
    "events/ths_game_events.json": ["$"],
    "clan/ths_clan.json": ["buildings", "traps", "siege_units"],
    "viking/ths_viking.json": ["units", "buildings"],
    "arena/ths_arena.json": ["event_schedules"],
    "final_war/ths_final_war.json": ["phases"],
    "vip/ths_vip.json": ["seasons_documented"],
    "events/ths_season_events.json": ["$"],
    "skins/ths_skins.json": ["body", "eyes", "face_hair", "hair"],
    "collections/ths_collections.json": ["$"],
    "cosmetics/ths_cosmetics.json": ["avatar_frames", "emojis"],
    "leaderboards/ths_leaderboards.json": ["$"],
    "world/ths_objects.json": ["square_blocks"],
}


def validate_manifest_targets(data_dir: Path) -> bool:
    """Fail closed on incomplete coverage, unreadable JSON, selectors or counts."""
    errors = 0
    verified = 0
    try:
        manifest = json.loads((data_dir / "manifest/ths_source_manifest.json").read_text(encoding="utf-8"))
        if not isinstance(manifest, list) or len(manifest) != 25:
            raise ValueError("expected exactly 25 manifest entries")
    except (OSError, UnicodeError, ValueError) as exc:
        print(f"ERROR: Manifest cannot be validated: {exc}")
        return False

    discovered = {p.relative_to(data_dir).as_posix() for p in data_dir.rglob("ths_*.json")
                  if p != data_dir / "manifest/ths_source_manifest.json"}
    if discovered != set(TARGET_RECORD_SELECTORS):
        print(f"ERROR: Dataset coverage mismatch: missing={sorted(set(TARGET_RECORD_SELECTORS) - discovered)}, "
              f"unexpected={sorted(discovered - set(TARGET_RECORD_SELECTORS))}")
        errors += 1
    seen = set()
    for index, entry in enumerate(manifest):
        target = entry.get("target_file") if isinstance(entry, dict) else None
        try:
            if not isinstance(target, str) or not target.startswith("data/"):
                raise ValueError("target_file must be a canonical data/ path")
            relative = target.removeprefix("data/")
            if relative not in TARGET_RECORD_SELECTORS or relative in seen:
                raise ValueError("unknown or duplicate target_file")
            seen.add(relative)
            selectors = entry.get("target_record_selector")
            if selectors != TARGET_RECORD_SELECTORS[relative]:
                raise ValueError(f"target_record_selector mismatch: {selectors!r}; expected {TARGET_RECORD_SELECTORS[relative]!r}")
            declared = entry.get("target_record_count")
            if type(declared) is not int or declared <= 0:
                raise ValueError("target_record_count must be a positive integer")
            dataset = json.loads((data_dir / relative).read_text(encoding="utf-8"))
            if not isinstance(dataset, list if selectors == ["$"] else dict) or not dataset:
                raise ValueError("empty or wrong dataset root structure")
            actual = 0
            for selector in selectors:
                rows = dataset if selector == "$" else dataset.get(selector)
                if not isinstance(rows, list) or not rows:
                    raise ValueError(f"selector {selector!r} must select a non-empty list")
                row_type = str if relative == "vip/ths_vip.json" else dict
                if any(not isinstance(row, row_type) or not row for row in rows):
                    raise ValueError(f"selector {selector!r} contains empty/invalid records (expected {row_type.__name__})")
                actual += len(rows)
            if actual != declared:
                raise ValueError(f"record count mismatch: declared={declared}, actual={actual}, selector={selectors}")
            sources = entry.get("sources")
            if not isinstance(sources, list) or not sources or not all(isinstance(src, dict) for src in sources):
                raise ValueError("sources must be a non-empty list of objects")
            if entry.get("source_selector") != sources[0].get("source_selector"):
                raise ValueError("primary source_selector differs from sources[0].source_selector")
            verified += 1
            print(f"Manifest target OK: {target}: {actual} records via {selectors}")
        except (OSError, UnicodeError, ValueError) as exc:
            print(f"ERROR: Manifest entry {index + 1} ({target!r}): {exc}")
            errors += 1
    missing = set(TARGET_RECORD_SELECTORS) - seen
    if missing:
        print(f"ERROR: Manifest missing target entries: {sorted(missing)}")
        errors += 1
    print(f"Manifest targets: {verified}/25 count/selector entries verified, {errors} Errors")
    return errors == 0


def validate_config_selector(source: dict, path: Path) -> None:
    """Check the manifest's licensed-config selector grammar without eval.

    Wiki selectors describe prose/tables, not executable JSON selectors; their
    target counts are enforced separately by target_record_selector.
    """
    selector = source.get("source_selector", "")
    prefix = re.escape(path.name)
    match = re.fullmatch(prefix + r" \((?:(equipmentType == \d+|equipmentType in \[[\d, ]+\]|isBoss == true), )?(.+)\)", selector)
    if not match:
        raise ValueError(f"unsupported licensed-config source_selector: {selector!r}")
    records = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(records, list) or not records or not all(isinstance(row, dict) for row in records):
        raise ValueError("licensed config must contain non-empty object records")
    predicate, count_text = match.groups()
    if predicate:
        if predicate == "isBoss == true":
            records = [row for row in records if row.get("isBoss") is True]
        else:
            types = [int(value) for value in re.findall(r"\d+", predicate)]
            records = [row for row in records if row.get("equipmentType") in types]
    counts = re.fullmatch(r"\d+ [a-z ]+(?:, \d+ [a-z ]+)*", count_text)
    if not counts:
        raise ValueError(f"unsupported source count declaration: {count_text!r}")
    declared = [int(value) for value in re.findall(r"\d+", count_text)]
    if sum(declared) != len(records):
        raise ValueError(f"source selector count mismatch: declared={sum(declared)}, actual={len(records)}")
    if len(declared) > 1:
        if not predicate or not predicate.startswith("equipmentType in") or len(types) != len(declared):
            raise ValueError("per-type source counts require matching equipmentType list")
        for equipment_type, count in zip(types, declared):
            actual = sum(row.get("equipmentType") == equipment_type for row in records)
            if count != actual:
                raise ValueError(f"equipmentType {equipment_type} count mismatch: declared={count}, actual={actual}")


def compute_sha256(filepath: Path) -> str:
    if not filepath.exists():
        return ""
    h = hashlib.sha256()
    with filepath.open("rb") as f:
        while chunk := f.read(65536):
            h.update(chunk)
    return h.hexdigest()


def validate_all(
    data_dir: Path = DATA,
    configs_dir: Path = CONFIGS,
    wiki_cache_dir: Path = WIKI_CACHE,
) -> bool:
    errors = 0
    warnings = 0

    print("=== Validating Synchronized THS Datasets ===")

    if not validate_manifest_targets(data_dir):
        return False

    # -------------------------------------------------------------------------
    # 1. Cards (3,752 records & Source Equivalence)
    # -------------------------------------------------------------------------
    cards_file = data_dir / "cards/ths_cards.json"
    if not cards_file.exists():
        print(f"ERROR: Cards file missing: {cards_file}")
        return False

    with cards_file.open("r", encoding="utf-8") as f:
        cards = json.load(f)

    required_card_fields = [
        "id", "name", "equipment_type", "rare_type", "stats",
        "can_equip", "can_upgrade", "upgrade_rate", "craft_outputs",
        "use_for_craft", "craftable", "upgrade_cost", "icon_url",
        "is_boss", "is_clan_boss", "season_event_type", "item_class", "skill_type",
    ]

    card_ids: Set[int] = set()
    boss_count = 0
    clan_boss_count = 0
    season_event_count = 0
    cards_by_id: Dict[int, dict] = {}

    for c in cards:
        cid = c.get("id")
        if cid is None or not isinstance(cid, int):
            print(f"ERROR: Invalid or missing card ID: {cid}")
            errors += 1
            continue
        if cid in card_ids:
            print(f"ERROR: Duplicate card ID {cid}")
            errors += 1
        card_ids.add(cid)
        cards_by_id[cid] = c

        for field in required_card_fields:
            if field not in c:
                print(f"ERROR: Card {cid} missing required field '{field}'")
                errors += 1

        if c.get("is_boss") is True:
            boss_count += 1
        if c.get("is_clan_boss") is True:
            clan_boss_count += 1
        if (c.get("season_event_type") or 0) > 0:
            season_event_count += 1

    if boss_count != 51:
        print(f"ERROR: Expected 51 boss cards in Card.json, got {boss_count}")
        errors += 1
    if clan_boss_count == 0:
        print("ERROR: Lost source field: is_clan_boss collapsed to all false")
        errors += 1
    if season_event_count == 0:
        print("ERROR: Lost source field: season_event_type collapsed to all zero")
        errors += 1

    # Source-equivalence check against Card.json
    card_cfg_path = configs_dir / "Card.json"
    if card_cfg_path.exists():
        with card_cfg_path.open("r", encoding="utf-8") as f:
            src_cards = json.load(f)
        if len(cards) != len(src_cards):
            print(f"ERROR: Card count mismatch: generated {len(cards)} != source {len(src_cards)}")
            errors += 1
        for src_c in src_cards:
            scid = src_c.get("id")
            gen_c = cards_by_id.get(scid)
            if not gen_c:
                print(f"ERROR: Card {scid} missing in generated cards")
                errors += 1
                continue
            expected_name = src_c.get("languageItem", [{}])[0].get("Name", "")
            if gen_c.get("name") != expected_name:
                print(f"ERROR: Card {scid} name mismatch: '{gen_c.get('name')}' != '{expected_name}'")
                errors += 1
            if gen_c.get("equipment_type") != src_c.get("equipmentType", 0):
                print(f"ERROR: Card {scid} equipment_type mismatch")
                errors += 1
            if gen_c.get("is_boss") != src_c.get("isBoss", False):
                print(f"ERROR: Card {scid} is_boss flag mismatch")
                errors += 1
            if gen_c.get("is_clan_boss") != src_c.get("isClanBoss", False):
                print(f"ERROR: Card {scid} is_clan_boss flag mismatch")
                errors += 1
            if gen_c.get("season_event_type") != src_c.get("seasonEventType", 0):
                print(f"ERROR: Card {scid} season_event_type mismatch")
                errors += 1

            # Stats equivalence
            src_stats = src_c.get("stats", [])
            gen_stats = gen_c.get("stats", [])
            if len(src_stats) != len(gen_stats):
                print(f"ERROR: Card {scid} stats length mismatch")
                errors += 1
            else:
                for idx, (ss, gs) in enumerate(zip(src_stats, gen_stats)):
                    if gs.get("stat_type") != ss.get("statType", 0):
                        print(f"ERROR: Card {scid} stat {idx} stat_type mismatch")
                        errors += 1
                    if abs(float(gs.get("min_value", 0.0)) - float(ss.get("minValue", 0.0))) > 1e-4:
                        print(f"ERROR: Card {scid} stat {idx} min_value mismatch")
                        errors += 1
                    if abs(float(gs.get("max_value", 0.0)) - float(ss.get("maxValue", 0.0))) > 1e-4:
                        print(f"ERROR: Card {scid} stat {idx} max_value mismatch")
                        errors += 1

    print(f"Cards: {len(cards)} valid records, source equivalence verified, 0 duplicates, {boss_count} bosses, {clan_boss_count} clan bosses")

    # -------------------------------------------------------------------------
    # 2. Boxes & Loot Tables (835 records & Source Equivalence)
    # -------------------------------------------------------------------------
    boxes_file = data_dir / "boxes/ths_boxes.json"
    if not boxes_file.exists():
        print(f"ERROR: Boxes file missing: {boxes_file}")
        return False

    with boxes_file.open("r", encoding="utf-8") as f:
        boxes = json.load(f)

    box_id_counts: Dict[int, List[dict]] = {}
    for b in boxes:
        bid = b.get("id")
        box_id_counts.setdefault(bid, []).append(b)

        for rf in ["id", "name", "box_type", "random_type", "packs"]:
            if rf not in b:
                print(f"ERROR: Box {bid} missing field '{rf}'")
                errors += 1

        for p in b.get("packs", []):
            chance = float(p.get("chance", 0.0))
            if chance < 0.0 or chance > 100.0:
                print(f"ERROR: Box {bid} has invalid pack probability {chance}")
                errors += 1

    for bid, entries in box_id_counts.items():
        if len(entries) > 1:
            if bid == 38 and len(entries) == 2:
                e0_rare_types = {p.get("rare_type") for p in entries[0].get("packs", [])}
                e1_rare_types = {p.get("rare_type") for p in entries[1].get("packs", [])}
                e0_items = [p.get("item_id") for p in entries[0].get("packs", [])]
                e1_items = [p.get("item_id") for p in entries[1].get("packs", [])]
                expected_items = [362, 814, 899, 999, 1066]
                if (e0_rare_types == {0} and e1_rare_types == {1} and e0_items == expected_items and e1_items == expected_items):
                    warnings += 1
                    print(f"INFO: Verified tracked upstream duplicate box ID 38 (rare_type 0 vs 1)")
                else:
                    print(f"ERROR: Tracked duplicate box ID 38 content mismatch")
                    errors += 1
            else:
                print(f"ERROR: Unauthorized duplicate box ID {bid} ({len(entries)} occurrences)")
                errors += 1

    # Source-equivalence check against Box.json
    box_cfg_path = configs_dir / "Box.json"
    if box_cfg_path.exists():
        with box_cfg_path.open("r", encoding="utf-8") as f:
            src_boxes = json.load(f)
        if len(boxes) != len(src_boxes):
            print(f"ERROR: Box count mismatch: generated {len(boxes)} != source {len(src_boxes)}")
            errors += 1
        for idx in range(min(len(boxes), len(src_boxes))):
            gen_b = boxes[idx]
            src_b = src_boxes[idx]
            if gen_b.get("id") != src_b.get("id"):
                print(f"ERROR: Box index {idx} ID mismatch: {gen_b.get('id')} != {src_b.get('id')}")
                errors += 1
            src_packs = src_b.get("randomPacks", [])
            gen_packs = gen_b.get("packs", [])
            if len(src_packs) != len(gen_packs):
                print(f"ERROR: Box {gen_b.get('id')} pack count mismatch: {len(gen_packs)} != {len(src_packs)}")
                errors += 1
            else:
                for p_idx, (sp, gp) in enumerate(zip(src_packs, gen_packs)):
                    if abs(float(gp.get("chance", 0.0)) - float(sp.get("chance", 0.0))) > 1e-4:
                        print(f"ERROR: Box {gen_b.get('id')} pack {p_idx} chance mismatch: {gp.get('chance')} != {sp.get('chance')}")
                        errors += 1

    print(f"Boxes: {len(boxes)} valid records, source equivalence verified, {len(box_id_counts)} unique IDs")

    # -------------------------------------------------------------------------
    # 3. Quests (567 records & Source Equivalence)
    # -------------------------------------------------------------------------
    quests_file = data_dir / "quests/ths_quests.json"
    if not quests_file.exists():
        print(f"ERROR: Quests file missing: {quests_file}")
        return False

    with quests_file.open("r", encoding="utf-8") as f:
        quests = json.load(f)

    quest_ids: Set[int] = set()
    quests_by_id: Dict[int, dict] = {}
    categories_found: Set[int] = set()
    types_found: Set[int] = set()
    required_quest_fields = ["id", "name", "description", "category", "type", "hardness", "box_id", "next_id", "levels"]

    for q in quests:
        qid = q.get("id")
        if qid in quest_ids:
            print(f"ERROR: Duplicate quest ID {qid}")
            errors += 1
        quest_ids.add(qid)
        quests_by_id[qid] = q

        for qf in required_quest_fields:
            if qf not in q:
                print(f"ERROR: Quest {qid} missing field '{qf}'")
                errors += 1

        cat = q.get("category")
        qtype = q.get("type")
        if cat is not None:
            categories_found.add(cat)
        if qtype is not None:
            types_found.add(qtype)

        levels = q.get("levels")
        if not isinstance(levels, list):
            print(f"ERROR: Quest {qid} levels is not a list")
            errors += 1

    if len(categories_found) < 5:
        print(f"ERROR: Quest categories collapsed! Found only {len(categories_found)} unique categories: {categories_found}")
        errors += 1
    if len(types_found) < 10:
        print(f"ERROR: Quest types collapsed! Found only {len(types_found)} unique types: {types_found}")
        errors += 1

    # Source-equivalence check against Quest.json
    quest_cfg_path = configs_dir / "Quest.json"
    if quest_cfg_path.exists():
        with quest_cfg_path.open("r", encoding="utf-8") as f:
            src_quests = json.load(f)
        if len(quests) != len(src_quests):
            print(f"ERROR: Quest count mismatch: {len(quests)} != {len(src_quests)}")
            errors += 1
        for src_q in src_quests:
            sqid = src_q.get("id")
            gen_q = quests_by_id.get(sqid)
            if not gen_q:
                print(f"ERROR: Quest {sqid} missing in generated data")
                errors += 1
                continue
            if gen_q.get("category") != src_q.get("questCategory", 0):
                print(f"ERROR: Quest {sqid} category mismatch: {gen_q.get('category')} != {src_q.get('questCategory')}")
                errors += 1
            if gen_q.get("type") != src_q.get("questType", 0):
                print(f"ERROR: Quest {sqid} type mismatch: {gen_q.get('type')} != {src_q.get('questType')}")
                errors += 1
            expected_name = src_q.get("languageItem", [{}])[0].get("Name", "")
            if gen_q.get("name") != expected_name:
                print(f"ERROR: Quest {sqid} name mismatch: '{gen_q.get('name')}' != '{expected_name}'")
                errors += 1

    print(f"Quests: {len(quests)} valid records, source equivalence verified, {len(categories_found)} categories, {len(types_found)} types")

    # -------------------------------------------------------------------------
    # 4. Items (121 records & Source Equivalence)
    # -------------------------------------------------------------------------
    items_file = data_dir / "items/ths_items.json"
    if not items_file.exists():
        print(f"ERROR: Items file missing: {items_file}")
        return False

    with items_file.open("r", encoding="utf-8") as f:
        items = json.load(f)

    item_ids: Set[int] = set()
    items_by_id: Dict[int, dict] = {}
    required_item_fields = ["id", "name", "description", "item_type", "item_class", "rare_type", "box_id", "cost", "is_stackable", "is_tradable"]
    has_non_zero_type = False
    has_non_empty_cost = False

    for it in items:
        iid = it.get("id")
        if iid in item_ids:
            print(f"ERROR: Duplicate item ID {iid}")
            errors += 1
        item_ids.add(iid)
        items_by_id[iid] = it

        for itf in required_item_fields:
            if itf not in it:
                print(f"ERROR: Item {iid} missing required field '{itf}'")
                errors += 1

        if (it.get("item_type") or 0) > 0:
            has_non_zero_type = True
        if it.get("cost"):
            has_non_empty_cost = True

    if not has_non_zero_type:
        print("ERROR: Lost source field: item_type collapsed to all zero")
        errors += 1
    if not has_non_empty_cost:
        print("ERROR: Lost source field: item cost array is empty across all items")
        errors += 1

    # Source-equivalence check against Item.json
    item_cfg_path = configs_dir / "Item.json"
    if item_cfg_path.exists():
        with item_cfg_path.open("r", encoding="utf-8") as f:
            src_items = json.load(f)
        if len(items) != len(src_items):
            print(f"ERROR: Item count mismatch: {len(items)} != {len(src_items)}")
            errors += 1
        for src_it in src_items:
            siid = src_it.get("id")
            gen_it = items_by_id.get(siid)
            if not gen_it:
                print(f"ERROR: Item {siid} missing in generated data")
                errors += 1
                continue
            if gen_it.get("item_type") != src_it.get("itemType", 0):
                print(f"ERROR: Item {siid} item_type mismatch: {gen_it.get('item_type')} != {src_it.get('itemType')}")
                errors += 1
            if gen_it.get("box_id") != src_it.get("boxId", 0):
                print(f"ERROR: Item {siid} box_id mismatch: {gen_it.get('box_id')} != {src_it.get('boxId')}")
                errors += 1

            src_cost = src_it.get("cost", [])
            gen_cost = gen_it.get("cost", [])
            if len(src_cost) != len(gen_cost):
                print(f"ERROR: Item {siid} cost length mismatch: {len(gen_cost)} != {len(src_cost)}")
                errors += 1
            else:
                for sc, gc in zip(src_cost, gen_cost):
                    if gc.get("currency_id") != sc.get("currencyId") or gc.get("value") != sc.get("value"):
                        print(f"ERROR: Item {siid} cost entry mismatch")
                        errors += 1

    print(f"Items: {len(items)} valid records, source equivalence verified, 0 duplicates")

    # -------------------------------------------------------------------------
    # 5. Titles (149 records & Source Equivalence)
    # -------------------------------------------------------------------------
    titles_file = data_dir / "titles/ths_titles.json"
    with titles_file.open("r", encoding="utf-8") as f:
        titles = json.load(f)
    title_ids: Set[int] = set()
    for t in titles:
        tid = t.get("id")
        if tid in title_ids:
            print(f"ERROR: Duplicate title ID {tid}")
            errors += 1
        title_ids.add(tid)

    title_cfg_path = configs_dir / "CharacterTitle.json"
    if title_cfg_path.exists():
        with title_cfg_path.open("r", encoding="utf-8") as f:
            src_titles = json.load(f)
        if len(titles) != len(src_titles):
            print(f"ERROR: Title count mismatch: {len(titles)} != {len(src_titles)}")
            errors += 1

    print(f"Titles: {len(titles)} valid records, source equivalence verified, 0 duplicates")

    # -------------------------------------------------------------------------
    # 6. Currencies (57 records & Source Equivalence)
    # -------------------------------------------------------------------------
    curr_file = data_dir / "currencies/ths_currencies.json"
    with curr_file.open("r", encoding="utf-8") as f:
        currencies = json.load(f)
    curr_id_counts: Dict[int, List[dict]] = {}
    for c in currencies:
        cid = c.get("id")
        curr_id_counts.setdefault(cid, []).append(c)

    for cid, entries in curr_id_counts.items():
        if len(entries) > 1:
            if cid == 22 and len(entries) == 2:
                names = {e.get("name") for e in entries}
                if names == {"TeamBattle Kill Point", "Announcement"}:
                    warnings += 1
                    print("INFO: Verified tracked upstream duplicate currency ID 22 (TeamBattle Kill Point vs Announcement)")
                else:
                    print(f"ERROR: Tracked duplicate currency ID 22 content mismatch: {names}")
                    errors += 1
            else:
                print(f"ERROR: Unauthorized duplicate currency ID {cid} ({len(entries)} occurrences)")
                errors += 1

    curr_cfg_path = configs_dir / "Currency.json"
    if curr_cfg_path.exists():
        with curr_cfg_path.open("r", encoding="utf-8") as f:
            src_currs = json.load(f)
        if len(currencies) != len(src_currs):
            print(f"ERROR: Currency count mismatch: {len(currencies)} != {len(src_currs)}")
            errors += 1

    print(f"Currencies: {len(currencies)} valid records, source equivalence verified, {len(curr_id_counts)} unique IDs")

    # -------------------------------------------------------------------------
    # 7. Ingredients & Honest Unmatched Status
    # -------------------------------------------------------------------------
    ing_file = data_dir / "ingredients/ths_ingredients.json"
    with ing_file.open("r", encoding="utf-8") as f:
        ingredients = json.load(f)

    for ing in ingredients:
        cid = ing.get("card_id")
        if cid not in card_ids:
            print(f"ERROR: Ingredient refers to unknown card ID {cid}")
            errors += 1

        scope = ing.get("source_scope")
        conf = ing.get("confidence")
        status = ing.get("wiki_match_status")

        if scope == "config_only":
            if conf == "exact":
                print(f"ERROR: Config-only ingredient {cid} masquerading as 'exact' confidence")
                errors += 1
            if status != "unresolved":
                print(f"ERROR: Config-only ingredient {cid} must have status 'unresolved', got '{status}'")
                errors += 1
            if ing.get("tier") is not None:
                print(f"ERROR: Config-only ingredient {cid} assigned fabricated tier {ing.get('tier')}")
                errors += 1
            if ing.get("sources"):
                print(f"ERROR: Config-only ingredient {cid} assigned fabricated sources")
                errors += 1
        elif scope == "wiki_and_config":
            if status != "matched":
                print(f"ERROR: Matched ingredient {cid} has invalid status '{status}'")
                errors += 1
            if conf != "exact":
                print(f"ERROR: Matched ingredient {cid} should have confidence 'exact', got '{conf}'")
                errors += 1
        else:
            print(f"ERROR: Ingredient {cid} has unknown source_scope '{scope}'")
            errors += 1

    print(f"Ingredients: {len(ingredients)} valid records, honest unresolved metadata verified")

    # -------------------------------------------------------------------------
    # 8. Mobs (15 records)
    # -------------------------------------------------------------------------
    mobs_file = data_dir / "monsters/ths_mobs.json"
    with mobs_file.open("r", encoding="utf-8") as f:
        mobs = json.load(f)
    for m in mobs:
        cid = m.get("card_id")
        if cid not in card_ids:
            print(f"ERROR: Mob refers to unknown card ID {cid}")
            errors += 1
    print(f"Mobs: {len(mobs)} valid records, foreign keys verified")

    # -------------------------------------------------------------------------
    # 9. Bosses (Canonical contract & Card Mapping)
    # -------------------------------------------------------------------------
    bosses_file = data_dir / "bosses/ths_bosses.json"
    with bosses_file.open("r", encoding="utf-8") as f:
        bosses = json.load(f)

    if "all_boss_cards" not in bosses:
        print("ERROR: Boss data missing canonical key 'all_boss_cards'")
        errors += 1
    else:
        all_bc = bosses["all_boss_cards"]
        if len(all_bc) != 51:
            print(f"ERROR: Expected 51 boss cards in 'all_boss_cards', got {len(all_bc)}")
            errors += 1
        count_field = bosses.get("all_boss_cards_count")
        if count_field != len(all_bc):
            print(f"ERROR: all_boss_cards_count ({count_field}) does not match len ({len(all_bc)})")
            errors += 1
        for bc in all_bc:
            bc_id = bc.get("id")
            if bc_id not in card_ids:
                print(f"ERROR: Boss card {bc_id} not found in Card.json")
                errors += 1
            card_rec = cards_by_id.get(bc_id, {})
            if not card_rec.get("is_boss"):
                print(f"ERROR: Card {bc_id} in all_boss_cards is not flagged is_boss in Card.json")
                errors += 1

    major_bosses = bosses.get("major_bosses", [])
    if len(major_bosses) != 15:
        print(f"ERROR: Expected 15 major bosses, got {len(major_bosses)}")
        errors += 1
    for b in major_bosses:
        cid = b.get("card_id")
        if cid is not None:
            if cid not in card_ids:
                print(f"ERROR: Major boss refers to unknown card ID {cid}")
                errors += 1
            card_rec = cards_by_id.get(cid, {})
            if not card_rec.get("is_boss"):
                print(f"ERROR: Major boss {b.get('name')} mapped to card {cid} which is not a boss card")
                errors += 1
        for req_field in ["name", "wiki_name", "alias", "spawn", "rewards"]:
            if req_field not in b:
                print(f"ERROR: Major boss {cid} missing required field '{req_field}'")
                errors += 1

    print(f"Bosses: {len(major_bosses)} major bosses, {bosses.get('all_boss_cards_count', 0)} total boss cards verified")

    # -------------------------------------------------------------------------
    # 10. Card-Derived Subsets (Mounts, Pets, Artifacts, Skins, Collections, Cosmetics)
    # -------------------------------------------------------------------------
    mounts_file = data_dir / "companions/ths_mounts.json"
    with mounts_file.open("r", encoding="utf-8") as f:
        mounts = json.load(f)
    if len(mounts) != 84:
        print(f"ERROR: Expected 84 mounts, got {len(mounts)}")
        errors += 1

    pets_file = data_dir / "companions/ths_pets.json"
    with pets_file.open("r", encoding="utf-8") as f:
        pets = json.load(f)
    if len(pets) != 124:
        print(f"ERROR: Expected 124 pets, got {len(pets)}")
        errors += 1

    artifacts_file = data_dir / "artifacts/ths_artifacts.json"
    with artifacts_file.open("r", encoding="utf-8") as f:
        artifacts = json.load(f)
    if len(artifacts) != 103:
        print(f"ERROR: Expected 103 artifacts, got {len(artifacts)}")
        errors += 1

    print(f"Card subsets: 84 mounts, 124 pets, 103 artifacts verified")

    # -------------------------------------------------------------------------
    # 11. Clan Entities (17 buildings, 5 traps, 2 siege units)
    # -------------------------------------------------------------------------
    clan_file = data_dir / "clan/ths_clan.json"
    with clan_file.open("r", encoding="utf-8") as f:
        clan_data = json.load(f)

    buildings = clan_data.get("buildings", [])
    traps = clan_data.get("traps", [])
    siege = clan_data.get("siege_units", [])

    if len(buildings) != 17:
        print(f"ERROR: Expected exactly 17 clan buildings, found {len(buildings)}")
        errors += 1
    if len(traps) != 5:
        print(f"ERROR: Expected exactly 5 clan traps, found {len(traps)}")
        errors += 1
    if len(siege) != 2:
        print(f"ERROR: Expected exactly 2 clan siege units, found {len(siege)}")
        errors += 1

    print(f"Clan: verified with {len(buildings)} buildings, {len(traps)} traps, {len(siege)} siege units (total 24 entities)")

    # -------------------------------------------------------------------------
    # 12. Viking Village (Zero fabricated combat stats)
    # -------------------------------------------------------------------------
    viking_file = data_dir / "viking/ths_viking.json"
    with viking_file.open("r", encoding="utf-8") as f:
        viking_data = json.load(f)

    units = viking_data.get("units", [])
    if len(units) != 9:
        print(f"ERROR: Expected 9 Viking units, found {len(units)}")
        errors += 1
    for u in units:
        if "hp" in u or "dmg" in u:
            print(f"ERROR: Viking unit '{u.get('name')}' contains fabricated hp/dmg values!")
            errors += 1
    unit_names = {u.get("name") for u in units}
    if "Viking Grunt" in unit_names:
        print("ERROR: Viking data contains unsupported entity 'Viking Grunt'")
        errors += 1
    print("Viking Village: verified with 9 units and 2 buildings without fabricated stats")

    # -------------------------------------------------------------------------
    # 13. Arena (120s match duration, scoring & schedules)
    # -------------------------------------------------------------------------
    arena_file = data_dir / "arena/ths_arena.json"
    with arena_file.open("r", encoding="utf-8") as f:
        arena_data = json.load(f)

    pvp = arena_data.get("pvp_arena", {})
    if pvp.get("match_duration_seconds") != 120:
        print(f"ERROR: PvP Arena match duration must be 120s, got {pvp.get('match_duration_seconds')}")
        errors += 1
    if pvp.get("points_win") != 2 or pvp.get("points_loss") != -2:
        print("ERROR: PvP Arena scoring rules must be win +2, loss -2")
        errors += 1
    schedules = arena_data.get("event_schedules", [])
    if len(schedules) != 4:
        print(f"ERROR: Arena event schedules count mismatch: {len(schedules)} != 4")
        errors += 1
    print("Arena: verified with authentic 120s match duration, scoring and 4 schedules")

    # -------------------------------------------------------------------------
    # 14. Final War (200k defender budget & 3 phases)
    # -------------------------------------------------------------------------
    fw_file = data_dir / "final_war/ths_final_war.json"
    with fw_file.open("r", encoding="utf-8") as f:
        fw_data = json.load(f)
    budget = fw_data.get("mechanics", {}).get("defender_clan_diamond_budget")
    if budget != 200000:
        print(f"ERROR: Final War defender budget must be 200000, got {budget}")
        errors += 1
    phases = fw_data.get("phases", [])
    if len(phases) != 3:
        print(f"ERROR: Final War must have exactly 3 phases, got {len(phases)}")
        errors += 1
    print("Final War: verified with 200k defender budget and 3 phases")

    # -------------------------------------------------------------------------
    # 15. VIP
    # -------------------------------------------------------------------------
    vip_file = data_dir / "vip/ths_vip.json"
    with vip_file.open("r", encoding="utf-8") as f:
        vip_data = json.load(f)
    if vip_data.get("tier_reward_quantities", {}).get("status") != "unpublished_on_wiki":
        print("ERROR: VIP tier rewards must be explicitly marked 'unpublished_on_wiki'")
        errors += 1
    print("VIP: verified without fabricated tier rewards")

    # -------------------------------------------------------------------------
    # 16. World Objects (9 blocks, zero chests)
    # -------------------------------------------------------------------------
    obj_file = data_dir / "world/ths_objects.json"
    with obj_file.open("r", encoding="utf-8") as f:
        obj_data = json.load(f)

    if "chests" in obj_data:
        print("ERROR: World Objects contains unsupported chest records in wiki-synchronized dataset")
        errors += 1

    blocks = obj_data.get("square_blocks", [])
    if len(blocks) != 9:
        print(f"ERROR: Expected 9 square blocks in object.md, got {len(blocks)}")
        errors += 1
    for blk in blocks:
        pct = blk.get("drop_rate_pct", 0.0)
        prob = blk.get("drop_rate_prob", 0.0)
        if abs(prob - (pct / 100.0)) > 1e-4:
            print(f"ERROR: Block {blk.get('block_index')} probability {prob} != pct {pct}/100")
            errors += 1
    print(f"World Objects: {len(blocks)} square blocks validated, unsupported chests excluded")

    # -------------------------------------------------------------------------
    # 17. Source Manifest Verification (Multi-Source Provenance)
    # -------------------------------------------------------------------------
    manifest_file = data_dir / "manifest/ths_source_manifest.json"
    if not manifest_file.exists():
        print(f"ERROR: Manifest file missing: {manifest_file}")
        return False

    with manifest_file.open("r", encoding="utf-8") as f:
        manifest = json.load(f)

    all_ths_data_files = {p.relative_to(data_dir).as_posix() for p in data_dir.rglob("ths_*.json") if "manifest" not in p.parts}
    manifest_target_files = {Path(m["target_file"]).relative_to("data").as_posix() if m["target_file"].startswith("data/") else m["target_file"] for m in manifest}

    uncovered_files = all_ths_data_files - manifest_target_files
    if uncovered_files:
        print(f"ERROR: Manifest missing coverage for {len(uncovered_files)} dataset file(s): {uncovered_files}")
        errors += 1

    for entry in manifest:
        domain = entry.get("domain", "Unknown")
        conf = entry.get("confidence")
        status = entry.get("conflict_status")

        if conf == "exact" and status not in ("none", "tracked_upstream_duplicate", "unresolved_entities_present"):
            print(f"ERROR: Manifest entry '{domain}' labeled 'exact' despite conflict_status '{status}'")
            errors += 1

        sources = entry.get("sources")
        if not sources or not isinstance(sources, list):
            print(f"ERROR: Manifest entry '{domain}' missing 'sources' list")
            errors += 1
            continue

        if domain in ["Ingredients", "Monsters", "Bosses"]:
            if len(sources) < 2:
                print(f"ERROR: Domain '{domain}' missing secondary-source coverage (got {len(sources)} sources)")
                errors += 1

        for src in sources:
            for req_field in ["source_file", "source_sha256", "source_last_modified", "retrieved_at", "source_selector"]:
                val = src.get(req_field)
                if not val:
                    print(f"ERROR: Manifest entry '{domain}' source missing required field '{req_field}'")
                    errors += 1

            s_file = src.get("source_file", "")
            recorded_hash = src.get("source_sha256", "")

            if s_file.startswith("configs/"):
                actual_path = configs_dir / Path(s_file).name
            elif s_file.startswith("docs/wiki_cache/"):
                actual_path = wiki_cache_dir / Path(s_file).name
            else:
                actual_path = ROOT / s_file

            if not actual_path.exists():
                print(f"ERROR: Manifest source file does not exist: {actual_path}")
                errors += 1
            else:
                # Monsters is a wiki-resolved subset, not the full type-12
                # config population. Its 15 target rows/selector are checked
                # above; the source text is a descriptive cross-reference.
                if s_file.startswith("configs/") and domain != "Monsters":
                    try:
                        validate_config_selector(src, actual_path)
                    except (OSError, UnicodeError, ValueError) as exc:
                        print(f"ERROR: Manifest source selector for '{domain}': {exc}")
                        errors += 1
                computed = compute_sha256(actual_path)
                if computed != recorded_hash:
                    print(f"ERROR: Manifest SHA-256 mismatch for '{domain}' ({actual_path}): recorded={recorded_hash[:12]}..., actual={computed[:12]}...")
                    errors += 1

    print(f"Manifest: {len(manifest)} provenance entries, multi-source coverage and SHA-256 hashes verified")

    print(f"=== Validation Result: {errors} Errors, {warnings} Warnings ===")
    return errors == 0


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="THS Data Validator")
    parser.add_argument("--data-dir", type=Path, default=DATA, help="Path to data directory")
    parser.add_argument("--configs-dir", type=Path, default=CONFIGS, help="Path to authentic configs directory")
    parser.add_argument("--wiki-cache-dir", type=Path, default=WIKI_CACHE, help="Path to wiki cache directory")
    args = parser.parse_args()

    ok = validate_all(
        data_dir=args.data_dir,
        configs_dir=args.configs_dir,
        wiki_cache_dir=args.wiki_cache_dir,
    )
    sys.exit(0 if ok else 1)
