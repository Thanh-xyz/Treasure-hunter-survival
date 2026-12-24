#!/usr/bin/env python3
"""
extract_ths_assets.py - Full-scale filter and extractor for authentic Treasure Hunter assets.
Extracts all ~20,200+ unique production-ready assets from assets/assets-ths into assets/treasure_hunter/
and registers them into docs/architecture/asset-manifest.json under verified license status.
Cleans up misplaced and orphaned assets from earlier iterations.
"""

import os
import sys
import csv
import json
import re
import glob
import hashlib
import shutil
from collections import defaultdict, Counter
from pathlib import Path

ROOT_DIR = Path(__file__).resolve().parent.parent.parent
CATALOG_PATH = ROOT_DIR / "assets/assets-ths/docs/research/asset_catalog.csv"
TARGET_BASE = ROOT_DIR / "assets/treasure_hunter"
MANIFEST_PATH = ROOT_DIR / "docs/architecture/asset-manifest.json"

EXCLUDE_PATTERNS = [
    r"z_ColorRamp",
    r"Gradient",
    r"Apple",
    r"Google",
    r"Facebook",
    r"Firebase",
    r"Default-Particle",
    r"Knob",
    r"Appsflyer",
    r"screenshot",
    r"leaderboard",
    r"watermark",
    r"trial",
    r"splash_screen_unity",
    r"palette[-_]",
    r"ldr_lll",
    r"areatex",
    r"searchtex",
    r"debugfont",
    r"bayermatrix",
]

def to_clean_name(name: str) -> str:
    name = re.sub(r"__\d+$", "", name)
    name = re.sub(r"__CAB-[a-f0-9]+$", "", name)
    name = re.sub(r"[^\w\s-]", "", name)
    name = re.sub(r"[\s_]+", "_", name).strip("_")
    s1 = re.sub(r"(.)([A-Z][a-z]+)", r"\1_\2", name)
    s2 = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", s1).lower()
    s2 = re.sub(r"_+", "_", s2)
    return s2

def get_path_id(filename: str) -> str:
    m = re.search(r"__(\d+)\.png$", filename)
    return m.group(1) if m else ""

def is_excluded(orig: str, dims: str) -> bool:
    for pat in EXCLUDE_PATTERNS:
        if re.search(pat, orig, re.IGNORECASE):
            return True
    if dims in ("1x1", "2x2", "1x2", "2x1", "4x1", "1x4", "64x1", "1x64", "256x1", "1x256"):
        return True
    if "x" in dims:
        try:
            w, h = [int(x) for x in dims.split("x")]
            if w <= 2 or h <= 2:
                return True
        except Exception:
            pass
    return False

def get_code_references() -> set[str]:
    pattern = re.compile(r"res://assets/treasure_hunter/([a-zA-Z0-9_\-\./]+)")
    refs = set()
    for ext in ("*.gd", "*.tscn"):
        for f in ROOT_DIR.glob(f"**/{ext}"):
            try:
                content = f.read_text(encoding="utf-8", errors="ignore")
                for m in pattern.finditer(content):
                    refs.add(m.group(1))
            except Exception:
                pass
    return refs

def get_protected_paths() -> set[str]:
    protected = get_code_references()
    for d in ["character/base", "monsters", "field", "items/potions", "items/ingredients"]:
        p = TARGET_BASE / d
        if p.exists():
            for f in os.listdir(p):
                if f.endswith(".png"):
                    rel = f"{d}/{f}"
                    protected.add(rel)
    return protected

def classify_and_route(row: dict, folder_context: dict) -> tuple[str, str, str]:
    """
    Returns (group, relative_dest_dir, base_name) or (None, None, None) if excluded.
    """
    orig = row["original_filename"]
    dims = row["dimensions"] or ""
    if is_excluded(orig, dims):
        return None, None, None
        
    src = row["source_location"].replace("/home/thanh/Documents/1.Projects/assets-ths/", "assets/assets-ths/")
    p = Path(src)
    folder = p.parts[-2]
    ctx = folder_context.get(folder, "")
    path_id = get_path_id(p.name)
    
    kebab = to_clean_name(orig)
    if not kebab:
        return None, None, None

    if ctx and ctx != kebab:
        base_name = f"{ctx}_{kebab}"
    elif path_id and ("sharedassets" in folder or kebab in ("run", "idle", "attack", "death", "ready", "footfronttop", "footbacktop")):
        base_name = f"{kebab}_{path_id}"
    else:
        base_name = kebab

    w, h = [int(x) for x in dims.split("x")] if "x" in dims else (0, 0)
    cat = row["category"]
    full_text = f"{ctx}_{kebab}".lower() if ctx else kebab.lower()

    # 1. UI Controls & Buttons
    if any(k in kebab for k in ["esc_to_exit", "loading", "spinner", "slider", "joystick", "hp_bar", "bar_"]):
        return "ui", "ui/controls", base_name
    if any(k in kebab for k in ["btn", "button", "checkmark", "plus2", "cross", "close", "arrow_btn", "toggle"]):
        return "ui", "ui/buttons", base_name
    if "emoji" in kebab:
        return "ui", "ui/emojis", base_name
    if any(k in kebab for k in ["selection", "cursor", "pointer", "reticle"]):
        return "ui", "ui/selection", base_name
    if any(k in kebab for k in ["treasure_hunter_logo", "logo_megacombat", "logo"]):
        return "ui", "ui/title", base_name
    if any(k in kebab for k in ["frame", "slot", "border", "badge", "rarity", "vip_", "limited_", "tournament_element", "rank"]):
        return "ui", "ui/badges_rarity", base_name
    if any(k in kebab for k in ["nerf_"]):
        return "ui", "ui/icons", base_name

    # 2. Map: Nature, Rocks, Terrain, Chests, Buildings, Structures
    if any(r in kebab for r in ["rock", "boulder", "stalagmite", "stalactite"]):
        return "rocks", "map/rocks", base_name
    if any(n in kebab for n in ["tree", "bush", "flower", "lotus", "plant", "leaf", "wheat", "crop", "vine", "mushroom", "stump", "cloud"]):
        return "nature", "map/nature", base_name
    if any(t in kebab for t in ["grass_border", "autotile", "terrain", "water", "road", "cliff", "sand", "path_", "floor"]):
        return "terrain", "map/terrain", base_name
    if cat == "Treasure & Containers" or any(c_name in kebab for c_name in ["box", "chest", "pot", "jar", "urn", "crate", "present"]):
        return "chests", "map/chests", base_name
    if any(b in kebab for b in ["town_hall", "forge", "store", "tower", "gate", "stable", "shop", "house", "castle", "windmill", "inn"]):
        return "buildings", "map/buildings", base_name
    if any(s in kebab for s in ["miner", "catapult", "fireplace", "totem", "lamp", "fence", "bridge", "airship", "altar", "statue", "fountain", "well", "prison", "barrel", "sign", "tomb"]):
        return "structures", "map/structures", base_name

    # 3. Items: Weapons, Materials, Consumables, Gear
    if cat == "Weapons" or any(w_name in kebab for w_name in ["weapon", "sword", "axe", "bow", "staff", "dagger", "spear", "hammer", "scythe", "pickaxe", "gun", "wand", "mob_weapons"]):
        return "weapons", "items/weapons", base_name
    if cat == "Materials & Stones" or any(m_name in kebab for m_name in ["stone", "diamond", "shard", "ore", "ingot", "ruby", "emerald", "gem", "crystal", "coin", "big_coin", "gold_rate"]):
        return "materials", "items/materials", base_name
    if cat == "Consumables & Potions" or any(c_name in kebab for c_name in ["elixir", "scroll", "potion", "food", "meat", "apple", "bread"]):
        return "consumables", "items/consumables", base_name
    if any(g in kebab for g in ["shield", "ring", "necklace", "amulet", "belt", "bracer"]):
        return "gear", "items/gear", base_name

    # 4. NPCs
    if cat == "NPCs" or any(n in kebab for n in ["donx", "mira", "kai", "malice", "nami"]):
        dest_dir = "npcs/general"
        for npc in ["donx", "mira", "kai", "malice", "nami"]:
            if npc in kebab:
                dest_dir = f"npcs/{npc}"
                break
        return "npcs", dest_dir, base_name

    # 5. Mounts (check full_text so all mount parts are grouped under mounts)
    if any(m in full_text for m in ["horse", "steed", "boar_mount", "mammoth", "triceratops", "reindeer", "pterosaur", "mount", "snowcow"]) or cat == "Mounts":
        if "icon" in kebab:
            return "mounts", "mounts/icons", base_name
        elif w >= 64 and h >= 64:
            return "mounts", "mounts/sheets", base_name
        else:
            return "mounts", "mounts/frames", base_name

    # 6. Pets & Eggs
    if any(p_name in full_text for p_name in ["pet", "egg", "yellow_duck", "rabbit", "rabit", "duck", "parrot", "eagle", "cat", "dog"]) or cat == "Pets":
        if "egg" in kebab:
            return "pets", "pets/eggs", base_name
        elif "icon" in kebab:
            return "pets", "pets/icons", base_name
        elif w >= 64 and h >= 64:
            return "pets", "pets/sheets", base_name
        else:
            return "pets", "pets/frames", base_name

    # 7. Bosses
    if any(b in full_text for b in ["titan", "trex", "dragon_boss", "overlord", "grumbletroll", "colossus", "warlord"]) or cat == "Bosses":
        if "icon" in kebab:
            return "bosses", "bosses/icons", base_name
        elif w >= 64 and h >= 64:
            return "bosses", "bosses/sheets", base_name
        else:
            return "bosses", "bosses/frames", base_name

    # 8. Monsters
    if any(m in full_text for m in ["slime", "skeleton", "orc", "turtle", "bat", "ghost", "goblin", "zombie", "mob", "monster", "scorpion", "snowbear", "cacodaemon", "snake", "naga", "dinosaur", "wolf", "bear", "boar", "phantom", "ogre", "troll", "dragon", "frog", "undeath"]) or cat == "Monsters":
        if "icon" in kebab:
            return "monsters", "monsters/icons", base_name
        elif w >= 64 and h >= 64:
            return "monsters", "monsters/sheets", base_name
        else:
            return "monsters", "monsters/frames", base_name

    # 9. Animation States
    if re.search(r"^(run|idle|attack|death|ready|jump|cast|summon|dead)", kebab):
        st = re.match(r"^(run|idle|attack|death|ready|jump|cast|summon|dead)", kebab).group(1)
        if st in ("jump",): st = "run"
        elif st in ("cast", "summon"): st = "ready"
        elif st in ("dead",): st = "death"
        return "animations", f"animations/{st}", base_name

    # 10. Character & Modular Paperdoll Rig Parts
    if cat in ("Player Character Modular Parts", "Armor & Equipment") or any(k in full_text for k in ["hair", "facehair", "face_hair", "beard", "helmet", "cloth", "robe", "armor", "boots", "boot", "shoe", "cape", "wing", "back", "body", "arm_", "foot", "head", "neck", "acc", "tail", "pant", "limbs", "eye", "skin"]):
        if any(k in kebab for k in ["eye", "pupil", "eyebrow"]):
            return "character", "character/eye", base_name
        elif "hair" in kebab and not any(k in kebab for k in ["face", "beard"]):
            return "character", "character/hair", base_name
        elif any(k in kebab for k in ["facehair", "face_hair", "beard", "mustache"]):
            return "character", "character/facehair", base_name
        elif any(k in kebab for k in ["helmet", "hat", "crown", "cap", "hood"]):
            return "character", "character/helmet", base_name
        elif any(k in kebab for k in ["cloth", "robe", "armor", "shirt", "tunic", "coat"]):
            return "character", "character/cloth", base_name
        elif any(k in kebab for k in ["boot", "shoe", "sandal"]):
            return "character", "character/boots", base_name
        elif any(k in kebab for k in ["body", "torso", "waist"]):
            return "character", "character/modular/bodies", base_name
        elif any(k in kebab for k in ["arm", "foot", "hand", "neck", "limb", "leg", "elbow", "knee"]):
            return "character", "character/modular/limbs", base_name
        elif any(k in kebab for k in ["back", "wing", "cape", "quiver"]):
            return "character", "character/back", base_name
        elif any(k in kebab for k in ["head", "skull"]):
            return "character", "character/modular/heads", base_name
        elif any(k in kebab for k in ["acc", "tail", "mask", "glasses", "earring"]):
            return "character", "character/modular/accessories", base_name
        elif cat == "Armor & Equipment":
            return "gear", "items/gear", base_name
        else:
            return "character", "character/modular/general", base_name

    # 11. Directional Parts
    if re.search(r"^(front|back|left|right|\d+_(front|back|left|right))", kebab):
        return "character", "character/modular/directional", base_name

    # 12. VFX
    if cat == "Effects & Projectiles" or any(v in kebab for v in ["slash", "scratch", "magic", "blast", "fire", "ice", "lightning", "spark", "beam", "holy", "buff", "aura", "circle", "trap", "poison", "spike", "web", "dust", "smoke", "explosion", "hit", "fx", "goo", "bubble", "light", "shine", "shiny", "glow", "explode", "destroy", "heal", "raindrops", "sprit"]):
        if any(s in kebab for s in ["slash", "scratch"]):
            return "vfx", "vfx/melee", base_name
        elif any(t in kebab for t in ["trap", "poison", "spike", "web", "bomb", "explosion", "explode"]):
            return "vfx", "vfx/traps", base_name
        elif any(a in kebab for a in ["holy", "buff", "aura", "circle", "halo", "shield", "barrier", "mesh_heal", "dot_texture"]):
            return "vfx", "vfx/auras_buffs", base_name
        else:
            return "vfx", "vfx/magic", base_name

    # 13. Backgrounds
    if cat == "Backgrounds / Banners" or any(b in kebab for b in ["banner", "background", "logo", "splash", "halloween", "christmas", "noel", "lunar_new_year", "thanksgiving", "birthday", "event", "season"]):
        if any(b in kebab for b in ["banner", "halloween", "christmas", "noel", "lunar_new_year", "thanksgiving", "birthday", "event", "season"]):
            return "backgrounds", "backgrounds/seasonal_banners", base_name
        else:
            return "backgrounds", "backgrounds/title_login", base_name

    # 14. UI Fallback
    if cat in ("UI Elements", "Icons & Badges") or any(u in kebab for u in ["icon", "ui", "hud", "tab", "stat", "text", "square"]):
        return "ui", "ui/icons", base_name

    return "animations", "animations/general", base_name

def main():
    dry_run = "--dry-run" in sys.argv
    execute = "--execute" in sys.argv or (not dry_run and len(sys.argv) == 1)

    if not CATALOG_PATH.exists():
        print(f"Error: Catalog not found at {CATALOG_PATH}")
        sys.exit(1)

    print(f"=== Treasure Hunter Full Asset Extractor & Reorganizer (Dry-run: {dry_run}) ===")

    protected_paths = get_protected_paths()
    print(f"Identified {len(protected_paths)} protected relative paths (referenced in code / critical rigs).")

    with open(CATALOG_PATH, "r", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))

    # Precompute folder contexts (texture names)
    by_folder = defaultdict(list)
    for r in rows:
        p = Path(r["source_location"])
        by_folder[p.parts[-2]].append(r)

    folder_context = {}
    for folder, items in by_folder.items():
        if folder == "sharedassets1.assets":
            continue
        textures = [it for it in items if "textures/" in it["source_location"]]
        if textures:
            textures.sort(key=lambda it: -int(it["dimensions"].split("x")[0]) if "x" in it["dimensions"] else 0)
            folder_context[folder] = to_clean_name(textures[0]["original_filename"])

    dest_map = {} # rel_dest_path -> candidate dict
    md5_seen = set()
    cat_counts = defaultdict(int)

    for r in rows:
        group, rel_dir, base_name = classify_and_route(r, folder_context)
        if not rel_dir:
            continue

        src = r["source_location"].replace("/home/thanh/Documents/1.Projects/assets-ths/", "assets/assets-ths/")
        abs_src = ROOT_DIR / src
        if not abs_src.exists():
            continue

        h = hashlib.md5(abs_src.read_bytes()).hexdigest()
        if h in md5_seen:
            continue

        path_id = get_path_id(Path(src).name)
        final_filename = f"{base_name}.png"
        rel_dest = f"{rel_dir}/{final_filename}"

        if rel_dest in dest_map and dest_map[rel_dest]["md5"] != h:
            unique_suffix = path_id if path_id else h[:6]
            final_filename = f"{base_name}_{unique_suffix}.png"
            rel_dest = f"{rel_dir}/{final_filename}"

        dest_map[rel_dest] = {
            "source_path": str(abs_src),
            "rel_source": src,
            "rel_dest": rel_dest,
            "group": group,
            "dimensions": r["dimensions"],
            "size": abs_src.stat().st_size,
            "md5": h,
            "original_filename": r["original_filename"]
        }
        md5_seen.add(h)
        cat_counts[group] += 1

    print("\n--- Summary of Candidates by Group ---")
    for grp, cnt in sorted(cat_counts.items(), key=lambda x: -x[1]):
        print(f"  {grp:20}: {cnt:5d} files")
    print(f"Total Unique Art Assets Selected: {len(dest_map)}")

    # Scan existing assets on disk
    existing_pngs = set()
    for root, dirs, files in os.walk(TARGET_BASE):
        for f in files:
            if f.endswith(".png"):
                rel = os.path.relpath(os.path.join(root, f), TARGET_BASE)
                existing_pngs.add(rel)

    all_valid_pngs = set(dest_map.keys()) | protected_paths
    orphans = existing_pngs - all_valid_pngs
    to_copy = set(dest_map.keys()) - existing_pngs
    preserved = set(dest_map.keys()) & existing_pngs

    print(f"\n--- Disk Alignment Preview ---")
    print(f"  Existing PNGs on disk : {len(existing_pngs):5d}")
    print(f"  Already in correct loc: {len(preserved):5d}")
    print(f"  New / Relocated to copy: {len(to_copy):5d}")
    print(f"  Misplaced / Orphans   : {len(orphans):5d} (will be cleanly removed)")

    if dry_run:
        print("\nDry-run complete. Run with --execute to perform file sync, cleanup, and manifest update.")
        return

    # 1. Clean up orphaned / misplaced files
    print(f"\nCleaning up {len(orphans)} orphaned and misplaced files...")
    deleted_count = 0
    for o in orphans:
        p = TARGET_BASE / o
        if p.exists():
            p.unlink()
            deleted_count += 1
        p_import = TARGET_BASE / f"{o}.import"
        if p_import.exists():
            p_import.unlink()

    # Clean up empty directories
    for root, dirs, files in os.walk(TARGET_BASE, topdown=False):
        if not os.listdir(root) and root != str(TARGET_BASE):
            try:
                os.rmdir(root)
            except Exception:
                pass
    print(f"Cleanup finished: {deleted_count} stale files deleted.")

    # 2. Copy new and relocated files
    print(f"\nCopying {len(to_copy)} new / relocated assets...")
    copied_count = 0
    for rel_dest in to_copy:
        item = dest_map[rel_dest]
        dest_path = TARGET_BASE / rel_dest
        dest_path.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(item["source_path"], dest_path)
        copied_count += 1
    print(f"Copy finished: {copied_count} files written.")

    # 3. Synchronize asset manifest
    print("\nSynchronizing docs/architecture/asset-manifest.json...")
    with open(MANIFEST_PATH, "r", encoding="utf-8") as f:
        manifest = json.load(f)

    # Retain existing entries:
    # 1. ALWAYS keep non-TH assets (original art, third-party packs, fonts)
    # 2. Keep TH assets only if they currently exist on disk
    current_disk_paths = set()
    for root, dirs, files in os.walk(TARGET_BASE):
        for f in files:
            if f.endswith(".png"):
                rel = os.path.relpath(os.path.join(root, f), TARGET_BASE)
                current_disk_paths.add(f"assets/treasure_hunter/{rel}")

    new_assets_list = []
    manifest_paths = set()

    for entry in manifest["assets"]:
        tpath = entry.get("target_path", "")
        if not tpath.startswith("assets/treasure_hunter/"):
            new_assets_list.append(entry)
            manifest_paths.add(tpath)
        elif tpath in current_disk_paths:
            new_assets_list.append(entry)
            manifest_paths.add(tpath)

    # Add missing entries from dest_map
    added_to_manifest = 0
    for rel_dest, item in dest_map.items():
        target_path_str = f"assets/treasure_hunter/{rel_dest}"
        if target_path_str in manifest_paths:
            continue

        w, h_dim = 0, 0
        if "x" in item["dimensions"]:
            try:
                w, h_dim = [int(x) for x in item["dimensions"].split("x")]
            except Exception:
                pass

        dims_val = [w, h_dim] if w > 0 and h_dim > 0 else None
        kebab_id = rel_dest.replace("/", ".").replace(".png", "")
        asset_id = f"th.{kebab_id}"

        entry = {
            "asset_id": asset_id,
            "category": item["group"],
            "source_path": None,
            "target_path": target_path_str,
            "file_format": "png",
            "dimensions": dims_val,
            "transparency": "transparent_or_partial",
            "animation": None,
            "usage": [],
            "provenance": {
                "status": "verified",
                "source": "Treasure Hunter – Survival 4.3.6 (Mega Combat Asset Usage License Agreement)",
                "creator": "Mega Combat",
                "license": "Mega Combat Asset Usage License Agreement",
                "license_ref": "docs/legal/Mega Combat Asset Usage License Agreement.pdf",
                "commercial_use": "yes",
                "modification": "yes",
                "attribution": None,
                "distribution_restrictions": None,
                "verified_by": "Thanh (Owner)",
                "verified_on": "2026-11-10"
            },
            "evidence_status": "verified_file_metadata",
            "integration_status": "selected",
            "notes": [
                f"Extracted from {item['rel_source']} under authorized owner license agreement."
            ]
        }
        new_assets_list.append(entry)
        manifest_paths.add(target_path_str)
        added_to_manifest += 1

    manifest["assets"] = new_assets_list
    with open(MANIFEST_PATH, "w", encoding="utf-8") as f:
        json.dump(manifest, f, indent=2, ensure_ascii=False)

    print(f"Manifest synchronized: {len(manifest['assets'])} total assets registered (Added: {added_to_manifest}, Stale removed: {len(manifest['assets']) - added_to_manifest}).")
    print("Asset extraction and reorganization complete!")

if __name__ == "__main__":
    main()
