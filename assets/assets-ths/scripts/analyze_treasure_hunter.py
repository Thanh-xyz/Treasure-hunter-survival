#!/usr/bin/env python3
"""Create a reproducible static-analysis bundle for Treasure Hunter Survival."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
import struct
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from typing import Any

import UnityPy
from UnityPy.classes import PPtr


SAFE_FILENAME = re.compile(r"[^A-Za-z0-9._() -]+")
IDENTIFIER_RE = re.compile(rb"(?<=\x00)[A-Za-z_][A-Za-z0-9_.$+`<>]{2,}(?=\x00)")
URL_RE = re.compile(r"https?://[^\s\"'<>]+", re.IGNORECASE)
IP_RE = re.compile(r"(?<![\d.])(?:\d{1,3}\.){3}\d{1,3}(?![\d.])")


def safe_name(value: str, fallback: str = "unnamed") -> str:
    value = SAFE_FILENAME.sub("_", value or "").strip(" ._")
    return value[:140] or fallback


def write_csv(path: Path, header: list[str], rows: list[list[Any]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as output:
        writer = csv.writer(output)
        writer.writerow(header)
        writer.writerows(rows)


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as source:
        for chunk in iter(lambda: source.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def classify_script(namespace: str, class_name: str) -> str:
    value = f"{namespace}.{class_name}".lower()
    groups = [
        ("anti_cheat", ("anticheat", "obscur", "tamper", "detector")),
        ("networking", ("network", "server", "client", "rpc", "mirror", "auth", "socket", "transport")),
        ("combat", ("combat", "damage", "attack", "skill", "ability", "health", "buff", "effect", "projectile", "shield")),
        ("inventory_items", ("inventory", "item", "equipment", "craft", "ingredient", "weapon", "armor", "card", "chest", "box")),
        ("quests", ("quest", "mission", "objective")),
        ("economy_shop", ("shop", "store", "purchase", "billing", "currency", "wallet", "reward", "iap", "ads")),
        ("clan_social", ("clan", "guild", "chat", "friend", "social", "mail")),
        ("arena_pvp", ("arena", "tournament", "pvp", "war", "matchmaking")),
        ("live_events", ("event", "season", "festival", "leaderboard")),
        ("world_map", ("map", "world", "building", "tile", "land", "dungeon")),
        ("character", ("character", "player", "pet", "movement", "avatar", "npc", "monster", "enemy")),
        ("ui", ("ui", "view", "window", "panel", "dialog", "button", "holder", "screen", "popup")),
        ("data_models", ("datamodel", "model", "request", "response", "config", "dto")),
    ]
    for category, keywords in groups:
        if any(keyword in value for keyword in keywords):
            return category
    return "misc"


def pointer_object(pointer: Any) -> Any | None:
    try:
        return pointer.deref()
    except Exception:
        return None


def pointer_parsed(pointer: Any) -> Any | None:
    try:
        return pointer.deref_parse_as_object()
    except Exception:
        return None


def analyze_environment(label: str, source: Path, output: Path) -> dict[str, Any]:
    print(f"[{label}] Loading {source}", flush=True)
    env = UnityPy.load(str(source))
    type_counts = Counter(obj.type.name for obj in env.objects)

    script_cache: dict[tuple[str, int], tuple[str, str, str]] = {}
    game_object_cache: dict[tuple[str, int], str] = {}
    script_rows: list[list[Any]] = []
    script_unique: dict[tuple[str, str, str], dict[str, Any]] = {}
    instance_rows: list[list[Any]] = []
    usage: dict[tuple[str, str, str], dict[str, Any]] = defaultdict(
        lambda: {"count": 0, "objects": set(), "asset_files": set()}
    )

    def read_script(pointer: Any) -> tuple[str, str, str]:
        obj = pointer_object(pointer)
        if obj is None:
            return ("", "", "")
        key = (obj.assets_file.name, obj.path_id)
        if key not in script_cache:
            try:
                data = obj.read()
                script_cache[key] = (
                    getattr(data, "m_AssemblyName", ""),
                    getattr(data, "m_Namespace", ""),
                    getattr(data, "m_ClassName", ""),
                )
            except Exception:
                script_cache[key] = ("", "", "")
        return script_cache[key]

    def read_game_object_name(pointer: Any) -> str:
        obj = pointer_object(pointer)
        if obj is None:
            return ""
        key = (obj.assets_file.name, obj.path_id)
        if key not in game_object_cache:
            try:
                game_object_cache[key] = getattr(obj.read(), "m_Name", "")
            except Exception:
                game_object_cache[key] = ""
        return game_object_cache[key]

    def read_monobehaviour_header(obj: Any) -> tuple[str, str, str, str, Any, str, str]:
        """Read the standard MonoBehaviour header even when UnityPy's generated schema is newer."""
        try:
            data = obj.read()
            assembly, namespace, class_name = read_script(getattr(data, "m_Script", None))
            game_object = read_game_object_name(getattr(data, "m_GameObject", None))
            return (
                assembly,
                namespace,
                class_name,
                game_object,
                getattr(data, "m_Enabled", ""),
                "generated",
                "",
            )
        except Exception as generated_error:
            try:
                raw = obj.get_raw_data()
                if len(raw) < 32:
                    raise ValueError(f"MonoBehaviour header is only {len(raw)} bytes")
                game_object_file_id, game_object_path_id = struct.unpack_from("<iq", raw, 0)
                enabled = raw[12]
                script_file_id, script_path_id = struct.unpack_from("<iq", raw, 16)
                name_length = struct.unpack_from("<i", raw, 28)[0]
                embedded_name = ""
                if 0 < name_length <= len(raw) - 32:
                    embedded_name = raw[32 : 32 + name_length].decode("utf-8", errors="replace")
                game_object_pointer = PPtr(
                    m_FileID=game_object_file_id,
                    m_PathID=game_object_path_id,
                    assetsfile=obj.assets_file,
                )
                script_pointer = PPtr(
                    m_FileID=script_file_id,
                    m_PathID=script_path_id,
                    assetsfile=obj.assets_file,
                )
                assembly, namespace, class_name = read_script(script_pointer)
                game_object = read_game_object_name(game_object_pointer) or embedded_name
                return assembly, namespace, class_name, game_object, enabled, "raw_header", str(generated_error)
            except Exception as raw_error:
                return "", "", "", "", "", "failed", f"{generated_error}; fallback: {raw_error}"

    for obj in env.objects:
        if obj.type.name == "MonoScript":
            try:
                data = obj.read()
                assembly = getattr(data, "m_AssemblyName", "")
                namespace = getattr(data, "m_Namespace", "")
                class_name = getattr(data, "m_ClassName", "")
                category = classify_script(namespace, class_name)
                script_rows.append(
                    [label, obj.assets_file.name, obj.path_id, assembly, namespace, class_name, category]
                )
                entry = script_unique.setdefault(
                    (assembly, namespace, class_name),
                    {"category": category, "sources": set(), "path_ids": set()},
                )
                entry["sources"].add(f"{label}:{obj.assets_file.name}")
                entry["path_ids"].add(str(obj.path_id))
            except Exception:
                pass

    processed = 0
    for obj in env.objects:
        if obj.type.name != "MonoBehaviour":
            continue
        processed += 1
        assembly, namespace, class_name, game_object, enabled, read_mode, read_error = read_monobehaviour_header(obj)
        category = classify_script(namespace, class_name) if class_name else "unknown"
        instance_rows.append(
            [
                label,
                obj.assets_file.name,
                obj.path_id,
                assembly,
                namespace,
                class_name,
                category,
                game_object,
                enabled,
                obj.byte_size,
                read_mode,
                read_error,
            ]
        )
        key = (assembly, namespace, class_name)
        usage[key]["count"] += 1
        if game_object and len(usage[key]["objects"]) < 20:
            usage[key]["objects"].add(game_object)
        if len(usage[key]["asset_files"]) < 20:
            usage[key]["asset_files"].add(obj.assets_file.name)
        if processed % 10000 == 0:
            print(f"[{label}] MonoBehaviour {processed}", flush=True)

    # Export TextAssets and calculate simple schemas for game configuration files.
    text_rows: list[list[Any]] = []
    config_rows: list[list[Any]] = []
    field_rows: list[list[Any]] = []
    endpoint_rows: set[tuple[str, str, str]] = set()
    text_root = output / "textassets" / label
    config_root = output / "configs"
    text_root.mkdir(parents=True, exist_ok=True)
    config_root.mkdir(parents=True, exist_ok=True)

    for obj in env.objects:
        if obj.type.name != "TextAsset":
            continue
        try:
            data = obj.read()
            name = getattr(data, "m_Name", "")
            raw_value = getattr(data, "m_Script", b"")
            raw = raw_value.encode("utf-8") if isinstance(raw_value, str) else bytes(raw_value)
            text = raw.decode("utf-8-sig", errors="replace")
            parsed = None
            extension = ".txt"
            try:
                parsed = json.loads(text)
                extension = ".json"
            except Exception:
                pass
            filename = f"{safe_name(name)}__{safe_name(obj.assets_file.name)}__{obj.path_id}{extension}"
            destination = text_root / filename
            destination.write_bytes(raw)
            digest = hashlib.sha256(raw).hexdigest()
            text_rows.append(
                [label, obj.assets_file.name, obj.path_id, name, len(raw), extension[1:], digest, destination]
            )

            for url in URL_RE.findall(text):
                endpoint_rows.add((name, "url", url.rstrip(".,;)]}")))
            for ip in IP_RE.findall(text):
                if all(0 <= int(part) <= 255 for part in ip.split(".")):
                    endpoint_rows.add((name, "ip", ip))

            if parsed is not None:
                canonical = config_root / f"{safe_name(name)}.json"
                if not canonical.exists() or len(raw) > canonical.stat().st_size:
                    canonical.write_text(json.dumps(parsed, ensure_ascii=False, indent=2), encoding="utf-8")
                if isinstance(parsed, list):
                    records = len(parsed)
                    dictionaries = [entry for entry in parsed if isinstance(entry, dict)]
                    keys = sorted({key for entry in dictionaries for key in entry})
                    json_type = "list"
                elif isinstance(parsed, dict):
                    records = 1
                    dictionaries = [parsed]
                    keys = sorted(parsed)
                    json_type = "object"
                else:
                    records = 1
                    dictionaries = []
                    keys = []
                    json_type = type(parsed).__name__
                config_rows.append([name, json_type, records, len(raw), ";".join(keys), canonical])

                if dictionaries:
                    all_keys = sorted({key for entry in dictionaries for key in entry})
                    for key in all_keys:
                        values = [entry[key] for entry in dictionaries if key in entry]
                        type_names = sorted({type(value).__name__ for value in values})
                        scalar_values = [
                            value for value in values if isinstance(value, (str, int, float, bool)) or value is None
                        ]
                        distinct = []
                        for value in scalar_values:
                            display = json.dumps(value, ensure_ascii=False)
                            if display not in distinct:
                                distinct.append(display)
                            if len(distinct) >= 10:
                                break
                        numeric = [value for value in values if isinstance(value, (int, float)) and not isinstance(value, bool)]
                        field_rows.append(
                            [
                                name,
                                key,
                                len(values),
                                ";".join(type_names),
                                min(numeric) if numeric else "",
                                max(numeric) if numeric else "",
                                "; ".join(distinct),
                            ]
                        )
        except Exception:
            pass

    # Build a compact scene hierarchy for level0/level1.
    scene_rows: list[list[Any]] = []
    for asset_file in env.files.values():
        if not hasattr(asset_file, "objects") or asset_file.name not in {"level0", "level1"}:
            continue
        game_objects: dict[int, Any] = {}
        transform_to_game_object: dict[int, int] = {}
        parent_transform: dict[int, int] = {}
        components_by_game_object: dict[int, list[str]] = defaultdict(list)

        for obj in asset_file.objects.values():
            if obj.type.name == "GameObject":
                try:
                    game_objects[obj.path_id] = obj.read()
                except Exception:
                    pass
            elif obj.type.name in {"Transform", "RectTransform"}:
                try:
                    transform = obj.read()
                    game_object_obj = pointer_object(transform.m_GameObject)
                    if game_object_obj is not None:
                        transform_to_game_object[obj.path_id] = game_object_obj.path_id
                    father_obj = pointer_object(transform.m_Father)
                    parent_transform[obj.path_id] = father_obj.path_id if father_obj is not None else 0
                except Exception:
                    pass

        game_object_to_transform = {value: key for key, value in transform_to_game_object.items()}
        for game_object_id, game_object in game_objects.items():
            for pair in getattr(game_object, "m_Component", []):
                component = pointer_object(pair.component)
                if component is None:
                    continue
                component_name = component.type.name
                if component.type.name == "MonoBehaviour":
                    assembly, namespace, class_name, _, _, _, _ = read_monobehaviour_header(component)
                    component_name = ".".join(part for part in (namespace, class_name) if part) or "MonoBehaviour"
                    if assembly and assembly != "Assembly-CSharp":
                        component_name = f"{component_name} [{assembly}]"
                components_by_game_object[game_object_id].append(component_name)

        path_cache: dict[int, str] = {}

        def hierarchy_path(game_object_id: int, visiting: set[int] | None = None) -> str:
            if game_object_id in path_cache:
                return path_cache[game_object_id]
            visiting = visiting or set()
            if game_object_id in visiting:
                return getattr(game_objects.get(game_object_id), "m_Name", str(game_object_id))
            visiting.add(game_object_id)
            name = getattr(game_objects.get(game_object_id), "m_Name", str(game_object_id))
            transform_id = game_object_to_transform.get(game_object_id, 0)
            father_transform_id = parent_transform.get(transform_id, 0)
            father_game_object_id = transform_to_game_object.get(father_transform_id, 0)
            if father_game_object_id and father_game_object_id in game_objects:
                value = f"{hierarchy_path(father_game_object_id, visiting)}/{name}"
            else:
                value = name
            path_cache[game_object_id] = value
            return value

        for game_object_id, game_object in game_objects.items():
            scene_rows.append(
                [
                    label,
                    asset_file.name,
                    game_object_id,
                    getattr(game_object, "m_Name", ""),
                    hierarchy_path(game_object_id),
                    getattr(game_object, "m_IsActive", ""),
                    ";".join(components_by_game_object.get(game_object_id, [])),
                ]
            )

    write_csv(
        output / "tables" / f"{label}_object_type_counts.csv",
        ["source", "object_type", "count"],
        [[label, object_type, count] for object_type, count in type_counts.most_common()],
    )
    write_csv(
        output / "tables" / f"{label}_monoscripts_all.csv",
        ["source", "asset_file", "path_id", "assembly", "namespace", "class", "category"],
        script_rows,
    )
    write_csv(
        output / "tables" / f"{label}_monobehaviour_instances.csv",
        [
            "source",
            "asset_file",
            "path_id",
            "assembly",
            "namespace",
            "class",
            "category",
            "game_object",
            "enabled",
            "byte_size",
            "read_mode",
            "read_error",
        ],
        instance_rows,
    )
    usage_rows = []
    for (assembly, namespace, class_name), details in usage.items():
        usage_rows.append(
            [
                assembly,
                namespace,
                class_name,
                classify_script(namespace, class_name) if class_name else "unknown",
                details["count"],
                ";".join(sorted(details["objects"])),
                ";".join(sorted(details["asset_files"])),
            ]
        )
    usage_rows.sort(key=lambda row: (-row[4], row[1], row[2]))
    write_csv(
        output / "tables" / f"{label}_script_usage.csv",
        ["assembly", "namespace", "class", "category", "instance_count", "example_game_objects", "asset_files"],
        usage_rows,
    )
    write_csv(
        output / "tables" / f"{label}_textassets.csv",
        ["source", "asset_file", "path_id", "name", "bytes", "format", "sha256", "output_file"],
        text_rows,
    )
    write_csv(
        output / "tables" / f"{label}_config_summary.csv",
        ["name", "json_type", "records", "bytes", "top_level_keys", "output_file"],
        config_rows,
    )
    write_csv(
        output / "tables" / f"{label}_config_fields.csv",
        ["config", "field", "occurrences", "types", "numeric_min", "numeric_max", "sample_values"],
        field_rows,
    )
    write_csv(
        output / "tables" / f"{label}_scene_gameobjects.csv",
        ["source", "scene", "path_id", "name", "hierarchy", "active", "components"],
        scene_rows,
    )
    write_csv(
        output / "tables" / f"{label}_text_endpoints.csv",
        ["text_asset", "kind", "value"],
        [list(row) for row in sorted(endpoint_rows)],
    )

    return {
        "label": label,
        "objects": len(env.objects),
        "type_counts": dict(type_counts),
        "scripts": len(script_unique),
        "assembly_csharp_scripts": sum(1 for key in script_unique if key[0] == "Assembly-CSharp"),
        "monobehaviours": len(instance_rows),
        "textassets": len(text_rows),
        "configs": len(config_rows),
        "scene_gameobjects": len(scene_rows),
    }


def analyze_native(root: Path, output: Path) -> dict[str, Any]:
    decoded = root / "analysis/TreasureHunter_analysis/decoded"
    library = decoded / "config.arm64_v8a/lib/arm64-v8a/libil2cpp.so"
    metadata = decoded / "base/assets/bin/Data/Managed/Metadata/global-metadata.dat"
    native = output / "native"
    native.mkdir(parents=True, exist_ok=True)

    commands = {
        "file.txt": ["file", str(library)],
        "readelf_header.txt": ["readelf", "-h", str(library)],
        "readelf_program_headers.txt": ["readelf", "-l", str(library)],
        "readelf_sections.txt": ["readelf", "-SW", str(library)],
        "readelf_dynamic.txt": ["readelf", "-d", str(library)],
        "readelf_symbols.txt": ["readelf", "-Ws", str(library)],
        "readelf_notes.txt": ["readelf", "-n", str(library)],
    }
    for filename, command in commands.items():
        result = subprocess.run(command, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, check=False)
        (native / filename).write_text(result.stdout, encoding="utf-8", errors="replace")

    for path, filename, minimum in (
        (library, "libil2cpp_strings.txt", "5"),
        (metadata, "global_metadata_strings.txt", "4"),
    ):
        with (native / filename).open("w", encoding="utf-8") as destination:
            subprocess.run(["strings", "-a", "-n", minimum, str(path)], stdout=destination, check=False)

    metadata_bytes = metadata.read_bytes()
    magic, version = struct.unpack_from("<II", metadata_bytes, 0)
    pairs = []
    for index, offset in enumerate(range(8, min(256, len(metadata_bytes)), 8)):
        section_offset, section_size = struct.unpack_from("<II", metadata_bytes, offset)
        pairs.append(
            {
                "index": index,
                "offset": section_offset,
                "size_or_count": section_size,
                "inside_file": section_offset <= len(metadata_bytes),
            }
        )
    header = {
        "magic_hex": f"0x{magic:08x}",
        "version_field": version,
        "file_size": len(metadata_bytes),
        "sha256": hashlib.sha256(metadata_bytes).hexdigest(),
        "offset_size_pairs": pairs,
    }
    (native / "global_metadata_header.json").write_text(json.dumps(header, indent=2), encoding="utf-8")

    identifiers = sorted({match.decode("ascii") for match in IDENTIFIER_RE.findall(metadata_bytes)})
    (native / "metadata_identifiers.txt").write_text("\n".join(identifiers) + "\n", encoding="utf-8")
    game_terms = [
        identifier
        for identifier in identifiers
        if re.search(
            r"(?i)(server|client|rpc|network|character|player|combat|damage|attack|skill|ability|inventory|item|quest|clan|guild|arena|shop|currency|wallet|reward|chest|box|craft|pet|map|building|event|season|leaderboard)",
            identifier,
        )
    ]
    (native / "game_logic_identifiers.txt").write_text("\n".join(game_terms) + "\n", encoding="utf-8")
    rpc_terms = [
        identifier
        for identifier in identifiers
        if re.match(r"(?i)^(server|client|cmd|rpc|targetrpc|network|onserver|onclient)", identifier)
    ]
    (native / "network_rpc_identifiers.txt").write_text("\n".join(rpc_terms) + "\n", encoding="utf-8")

    hashes = [
        ["libil2cpp.so", library.stat().st_size, sha256(library)],
        ["global-metadata.dat", metadata.stat().st_size, sha256(metadata)],
    ]
    write_csv(native / "hashes.csv", ["file", "bytes", "sha256"], hashes)
    return {
        "metadata_magic": header["magic_hex"],
        "metadata_version_field": version,
        "metadata_identifiers": len(identifiers),
        "game_logic_identifiers": len(game_terms),
        "network_rpc_identifiers": len(rpc_terms),
        "libil2cpp_bytes": library.stat().st_size,
        "metadata_bytes": metadata.stat().st_size,
    }


def create_combined_reports(output: Path, summaries: list[dict[str, Any]], native: dict[str, Any]) -> None:
    table_root = output / "tables"
    assembly_csharp_rows: dict[tuple[str, str], dict[str, Any]] = {}
    category_counts = Counter()
    for source_file in table_root.glob("*_monoscripts_all.csv"):
        with source_file.open(newline="", encoding="utf-8") as source:
            for row in csv.DictReader(source):
                if row["assembly"] != "Assembly-CSharp":
                    continue
                key = (row["namespace"], row["class"])
                entry = assembly_csharp_rows.setdefault(
                    key, {"category": row["category"], "sources": set(), "path_ids": set()}
                )
                entry["sources"].add(f"{row['source']}:{row['asset_file']}")
                entry["path_ids"].add(row["path_id"])
    rows = []
    for (namespace, class_name), details in assembly_csharp_rows.items():
        category_counts[details["category"]] += 1
        rows.append(
            [namespace, class_name, details["category"], ";".join(sorted(details["sources"])), ";".join(sorted(details["path_ids"]))]
        )
    rows.sort(key=lambda row: (row[2], row[0], row[1]))
    write_csv(
        table_root / "assembly_csharp_scripts.csv",
        ["namespace", "class", "category", "sources", "path_ids"],
        rows,
    )
    write_csv(
        table_root / "assembly_csharp_category_counts.csv",
        ["category", "script_count"],
        [[category, count] for category, count in category_counts.most_common()],
    )

    remote_config = output / "configs/RemoteConfig.json"
    if remote_config.exists():
        data = json.loads(remote_config.read_text(encoding="utf-8"))
        regions = data.get("serverRegions", []) if isinstance(data, dict) else []
        keys = sorted({key for region in regions if isinstance(region, dict) for key in region})
        write_csv(
            table_root / "network_regions.csv",
            keys,
            [[region.get(key, "") for key in keys] for region in regions if isinstance(region, dict)],
        )

    reports = output / "reports"
    reports.mkdir(parents=True, exist_ok=True)
    total_objects = sum(summary["objects"] for summary in summaries)
    total_behaviours = sum(summary["monobehaviours"] for summary in summaries)
    total_textassets = sum(summary["textassets"] for summary in summaries)
    total_configs = sum(summary["configs"] for summary in summaries)
    total_scenes = sum(summary["scene_gameobjects"] for summary in summaries)
    report = f"""# Treasure Hunter Survival 4.3.6 - Static analysis

## Scope and limits

This analysis is based on the decoded Android/Unity client. It does not contain the original C#
source project. Game C# was compiled through IL2CPP into ARM64 native code. Server-side logic is
not present in the XAPK. No live servers were contacted and no network probing was performed.

## Inventory

- Unity version: 6000.6.2f1
- Total Unity objects indexed: {total_objects:,}
- MonoBehaviour instances indexed: {total_behaviours:,}
- Unique Assembly-CSharp scripts: {len(rows):,}
- TextAssets exported: {total_textassets:,}
- JSON configurations identified: {total_configs:,}
- Scene GameObjects indexed: {total_scenes:,}
- Metadata magic: {native['metadata_magic']}
- Metadata version field: {native['metadata_version_field']}
- Metadata identifiers: {native['metadata_identifiers']:,}
- Game/network-related identifiers: {native['game_logic_identifiers']:,}
- RPC/network-style identifiers: {native['network_rpc_identifiers']:,}

## Confirmed architecture

- `Assembly-CSharp` contains game-specific types and mechanics.
- Mirror, KCP, Telepathy and SimpleWebTransport provide client/server networking.
- ACTk and obscured value types provide client-side anti-cheat/tamper resistance.
- Pairip protects Android startup, licensing and native loading.
- Addressables and large JSON TextAssets provide content and balance data.
- Important authoritative decisions may execute only on the remote game server.

## High-value outputs

- `tables/assembly_csharp_scripts.csv`: game script class catalog and categories.
- `tables/*_script_usage.csv`: component counts and example GameObjects.
- `tables/*_monobehaviour_instances.csv`: script-to-object attachment map.
- `tables/*_scene_gameobjects.csv`: scene hierarchy and component lists.
- `configs/`: extracted gameplay and service configuration JSON.
- `tables/*_config_fields.csv`: top-level field types, ranges and sample values.
- `tables/network_regions.csv`: network regions from the embedded RemoteConfig.
- `native/network_rpc_identifiers.txt`: likely Mirror/server/client method identifiers.
- `native/game_logic_identifiers.txt`: identifiers relevant to game mechanics.
- `native/readelf_*.txt`: native ELF structure and exported IL2CPP API symbols.

## Interpretation warning

Names such as `Server...` found in the client do not prove that authoritative server
implementation is included. Mirror client builds can retain RPC stubs, serializers, data models
and prediction code while the decisive implementation remains on the server.
"""
    (reports / "ANALYSIS.md").write_text(report, encoding="utf-8")

    summary = {"unity_sources": summaries, "native": native, "assembly_csharp_categories": dict(category_counts)}
    (reports / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--root",
        type=Path,
        default=Path("/home/thanh/Documents/1.Projects/assets-ths"),
    )
    args = parser.parse_args()
    root = args.root.resolve()
    output = root / "code-analysis"
    output.mkdir(parents=True, exist_ok=True)

    decoded = root / "analysis/TreasureHunter_analysis/decoded/base/assets"
    sources = [
        ("unity_data", decoded / "bin/Data"),
        ("addressables", decoded / "aa/Android"),
    ]
    summaries = [analyze_environment(label, source, output) for label, source in sources]
    native = analyze_native(root, output)
    create_combined_reports(output, summaries, native)
    print(f"Analysis written to {output}", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
