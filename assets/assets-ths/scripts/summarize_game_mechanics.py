#!/usr/bin/env python3
"""Summarize extracted Treasure Hunter configuration and script inventories."""

from __future__ import annotations

import csv
import json
from collections import Counter
from pathlib import Path
from typing import Any


ROOT = Path("/home/thanh/Documents/1.Projects/assets-ths")
ANALYSIS = ROOT / "code-analysis"


def load_config(name: str) -> Any:
    return json.loads((ANALYSIS / "configs" / f"{name}.json").read_text(encoding="utf-8"))


def value_label(value: Any) -> str:
    if value is None:
        return "null"
    if isinstance(value, bool):
        return str(value).lower()
    if isinstance(value, (str, int, float)):
        return str(value)
    return json.dumps(value, ensure_ascii=False, sort_keys=True)


def distribution(records: list[dict[str, Any]], field: str) -> dict[str, int]:
    return dict(Counter(value_label(record.get(field)) for record in records).most_common())


def table(lines: list[str], rows: list[tuple[Any, ...]]) -> None:
    for row in rows:
        lines.append("- " + ": ".join(str(value) for value in row))


def main() -> int:
    configs = {
        name: load_config(name)
        for name in (
            "Card",
            "Box",
            "Quest",
            "Item",
            "Bundle",
            "CharacterTitle",
            "Currency",
            "GameEvent",
            "LeaderboardConfig",
            "NewArenaConfig",
            "Arena",
            "SeasonEventReward",
            "ServerInfo",
            "RemoteConfig",
        )
    }

    script_categories = {}
    with (ANALYSIS / "tables/assembly_csharp_category_counts.csv").open(newline="", encoding="utf-8") as source:
        for row in csv.DictReader(source):
            script_categories[row["category"]] = int(row["script_count"])

    top_usage = []
    with (ANALYSIS / "tables/unity_data_script_usage.csv").open(newline="", encoding="utf-8") as source:
        for row in csv.DictReader(source):
            if row["assembly"] == "Assembly-CSharp":
                top_usage.append(
                    {
                        "class": ".".join(part for part in (row["namespace"], row["class"]) if part),
                        "category": row["category"],
                        "instances": int(row["instance_count"]),
                        "examples": row["example_game_objects"].split(";")[:8],
                    }
                )
    top_usage.sort(key=lambda row: -row["instances"])

    scene_roots = []
    with (ANALYSIS / "tables/unity_data_scene_gameobjects.csv").open(newline="", encoding="utf-8") as source:
        for row in csv.DictReader(source):
            if "/" not in row["hierarchy"]:
                scene_roots.append(
                    {"scene": row["scene"], "name": row["name"], "components": row["components"].split(";")}
                )

    remote = configs["RemoteConfig"]
    regions = remote.get("serverRegions", [])
    unique_ips = sorted({region.get("ServerIp", "") for region in regions})
    port_pairs = sorted({(region.get("tcpPort"), region.get("udpPort")) for region in regions})

    rpc_file = ANALYSIS / "native/network_rpc_identifiers.txt"
    rpc_names = [line.strip() for line in rpc_file.read_text(encoding="utf-8").splitlines() if line.strip()]
    important_rpc = [
        name
        for name in rpc_names
        if any(
            term in name.lower()
            for term in (
                "attack",
                "damage",
                "skill",
                "quest",
                "inventory",
                "item",
                "box",
                "chest",
                "clan",
                "arena",
                "shop",
                "craft",
                "reward",
                "token",
                "automation",
                "autosell",
            )
        )
    ]

    summary = {
        "record_counts": {name: len(value) if isinstance(value, list) else 1 for name, value in configs.items()},
        "script_categories": script_categories,
        "top_script_usage": top_usage[:100],
        "network": {
            "regions": len(regions),
            "unique_ips": unique_ips,
            "ports": port_pairs,
            "hidden_regions": sum(bool(region.get("isHidden")) for region in regions),
            "new_regions": sum(bool(region.get("isNew")) for region in regions),
        },
        "card": {
            field: distribution(configs["Card"], field)
            for field in (
                "itemClass",
                "equipmentType",
                "rareType",
                "skillType",
                "seasonEventType",
                "canEquip",
                "craftable",
                "canUpgrade",
                "canSell",
                "canSummon",
                "isBoss",
            )
        },
        "quest": {
            field: distribution(configs["Quest"], field)
            for field in (
                "questCategory",
                "questType",
                "questResetSchedule",
                "hardness",
                "canReroll",
                "isMultiLevel",
                "isVipRequire",
            )
        },
        "box": {
            field: distribution(configs["Box"], field)
            for field in ("boxType", "randomType", "isSeason", "isEventType")
        },
        "item": {
            field: distribution(configs["Item"], field)
            for field in ("itemType", "isDailyReward", "vipLevel")
        },
        "scene_roots": scene_roots,
        "important_rpc_identifiers": important_rpc,
    }
    (ANALYSIS / "reports/mechanics_summary.json").write_text(
        json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8"
    )

    lines = [
        "# Phan tich logic va co che Treasure Hunter Survival 4.3.6",
        "",
        "## Ket luan nhanh",
        "",
        "XAPK co chua logic client va du lieu can bang game, nhung khong chua source C# goc va khong chua ",
        "toan bo logic server. `Assembly-CSharp` da duoc bien dich IL2CPP thanh ma ARM64 trong ",
        "`libil2cpp.so`; ten class/method/field van con trong metadata va du lieu Unity.",
        "",
        "Da lap chi muc 828 class game rieng, 50.985 MonoBehaviour, 30.231 GameObject trong scene, ",
        "24 cau hinh JSON va 128.871 identifier tu metadata.",
        "",
        "## Du lieu gameplay trich xuat",
        "",
    ]
    table(lines, [(name, count) for name, count in summary["record_counts"].items()])
    lines += ["", "## Nhom class Assembly-CSharp", ""]
    table(lines, [(category, count) for category, count in sorted(script_categories.items(), key=lambda item: -item[1])])
    lines += [
        "",
        "## Co che nhan dien duoc",
        "",
        "- Combat: health, normal/critical/fury damage, shockwave, AOE, projectile, buff/debuff, poison, shield va summon mob.",
        "- Character: body/sprite, equipment, inventory, wallet, pet, mount, title, movement va auto-path.",
        "- Item/economy: craft, upgrade, sell, auto-sell, auto-merge, shop, box/chest, IAP, currency va reward.",
        "- Quest: main/cyclic/event quest, reroll, multi-level, reset schedule, VIP requirements va progress RPC.",
        "- Clan/social: clan membership, recruitment, chat, buildings, pet egg/stable, protection va clan war.",
        "- Arena/PVP: dang ky, matchmaking, team battle, revive, score, reward va leaderboard.",
        "- Live events: season/festival, game-event schedule, server age conditions va event reward.",
        "- World: map, building placement, NPC, chest, world config, automation va navigation.",
        "",
        "## Network va ranh gioi client/server",
        "",
        f"- RemoteConfig co {len(regions)} region, {len(unique_ips)} dia chi dich va cac cap cong {port_pairs}.",
        "- Networking dung Mirror, KCP, Telepathy va SimpleWebTransport.",
        "- Metadata co nhieu `Cmd...`, `Rpc...`, `Server...`, `Client...`; day la dau vet RPC, serializer va client prediction.",
        "- Ten `Server...` trong APK khong dong nghia voi viec server implementation nam trong APK.",
        "- Cac quyet dinh quan trong ve tai khoan, kinh te, item va combat co the duoc xac thuc lai tren server.",
        "- Bao cao chi phan tich tinh; khong ket noi, quet hay thu nghiem cac may chu nay.",
        "",
        "## Scene va thanh phan khoi dong",
        "",
    ]
    for root in scene_roots:
        components = ", ".join(root["components"][:10])
        lines.append(f"- `{root['scene']}/{root['name']}`: {components}")
    lines += ["", "## Script xuat hien nhieu", ""]
    for entry in top_usage[:30]:
        examples = ", ".join(entry["examples"][:5])
        lines.append(
            f"- `{entry['class']}` ({entry['category']}): {entry['instances']} instance; vi du: {examples}"
        )
    lines += [
        "",
        "## Dau vet RPC dang chu y",
        "",
    ]
    for name in important_rpc[:150]:
        lines.append(f"- `{name}`")
    lines += [
        "",
        "## Gioi han phuc hoi source",
        "",
        "- Khong co file `.cs` goc, comment, ten bien cuc bo hoac lich su project.",
        "- Metadata header co version field 108 va game dung Pairip/OPS Obfuscator/ACTk, nen cong cu IL2CPP pho thong co the can cap nhat hoac xu ly bao ve.",
        "- UnityPy doc duoc MonoScript va header component; 50.692 MonoBehaviour Unity Data can fallback header vi schema Unity 6 khong khop hoan toan.",
        "- De co pseudocode can dung Cpp2IL/Il2CppDumper phu hop Unity 6000, sau do phan tich ARM64 bang Ghidra.",
        "- Ket qua pseudocode van khong the khoi phuc project Unity ban dau mot cach chinh xac.",
        "",
        "## Tep quan trong",
        "",
        "- `tables/assembly_csharp_scripts.csv`: danh sach class game.",
        "- `tables/unity_data_script_usage.csv`: class gan vao GameObject nao va tan suat.",
        "- `tables/unity_data_scene_gameobjects.csv`: cay scene va component.",
        "- `tables/unity_data_monobehaviour_instances.csv`: toan bo MonoBehaviour da lap chi muc.",
        "- `configs/`: du lieu gameplay/can bang da chuyen thanh JSON.",
        "- `native/network_rpc_identifiers.txt`: identifier network/RPC.",
        "- `native/game_logic_identifiers.txt`: identifier logic game.",
        "- `native/readelf_*.txt`: cau truc ELF cua libil2cpp.so.",
        "- `reports/mechanics_summary.json`: thong ke phan phoi chi tiet.",
    ]
    (ANALYSIS / "reports/PHAN_TICH_VI.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
