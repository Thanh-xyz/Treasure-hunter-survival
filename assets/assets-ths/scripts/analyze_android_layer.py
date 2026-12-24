#!/usr/bin/env python3
"""Analyze the Android wrapper, protection layer and Unity assembly inventory."""

from __future__ import annotations

import csv
import hashlib
import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree


ROOT = Path("/home/thanh/Documents/1.Projects/assets-ths")
DECODED = ROOT / "analysis/TreasureHunter_analysis/decoded"
OUTPUT = ROOT / "code-analysis/android"
TABLES = ROOT / "code-analysis/tables"
ANDROID_NS = "{http://schemas.android.com/apk/res/android}"
CONST_STRING = re.compile(r'const-string(?:/jumbo)?\s+[^,]+,\s+"(.*)"')
URL_RE = re.compile(r"https?://[^\s\"'<>]+", re.IGNORECASE)
IP_RE = re.compile(r"(?<![\d.])(?:\d{1,3}\.){3}\d{1,3}(?![\d.])")


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as source:
        for chunk in iter(lambda: source.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def write_csv(path: Path, header: list[str], rows: list[list[object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as output:
        writer = csv.writer(output)
        writer.writerow(header)
        writer.writerows(rows)


def main() -> int:
    OUTPUT.mkdir(parents=True, exist_ok=True)
    manifest_path = DECODED / "base/AndroidManifest.xml"
    root = ElementTree.parse(manifest_path).getroot()
    app = root.find("application")

    permissions = sorted(
        {
            node.attrib.get(ANDROID_NS + "name", "")
            for node in root.findall("uses-permission")
            if node.attrib.get(ANDROID_NS + "name")
        }
    )
    write_csv(OUTPUT / "permissions.csv", ["permission"], [[permission] for permission in permissions])

    component_rows = []
    if app is not None:
        for component_type in ("activity", "activity-alias", "service", "receiver", "provider"):
            for node in app.findall(component_type):
                component_rows.append(
                    [
                        component_type,
                        node.attrib.get(ANDROID_NS + "name", ""),
                        node.attrib.get(ANDROID_NS + "exported", ""),
                        node.attrib.get(ANDROID_NS + "permission", ""),
                        node.attrib.get(ANDROID_NS + "authorities", ""),
                        len(node.findall("intent-filter")),
                    ]
                )
    write_csv(
        OUTPUT / "components.csv",
        ["type", "name", "exported", "permission", "authorities", "intent_filters"],
        component_rows,
    )

    smali_roots = sorted(path for path in (DECODED / "base").glob("smali*") if path.is_dir())
    package_counts = Counter()
    class_rows = []
    pairip_rows = []
    game_package_rows = []
    endpoint_rows = set()
    protection_hits = Counter()
    protection_terms = {
        "pairip": "Pairip application/licensing/VM protection",
        "integrity": "Google Play Integrity",
        "anticheat": "Anti-cheat",
        "obfuscator": "Obfuscation",
        "signaturecheck": "Signature verification",
        "vmdecryptor": "Pairip VM decryptor",
    }

    for smali_root in smali_roots:
        for path in smali_root.rglob("*.smali"):
            relative = path.relative_to(smali_root).with_suffix("")
            parts = relative.parts
            package = ".".join(parts[:-1])
            top_package = ".".join(parts[:3]) if len(parts) >= 3 else ".".join(parts[:-1])
            package_counts[top_package] += 1
            class_name = ".".join(parts)
            class_rows.append([smali_root.name, class_name, str(path)])
            lower = class_name.lower()
            if lower.startswith("com.pairip."):
                pairip_rows.append([class_name, str(path)])
            if lower.startswith("com.megacombat.treasurehunter."):
                game_package_rows.append([class_name, str(path)])
            for term, description in protection_terms.items():
                if term in lower:
                    protection_hits[description] += 1

            try:
                for line_number, line in enumerate(path.read_text(encoding="utf-8", errors="replace").splitlines(), 1):
                    match = CONST_STRING.search(line)
                    if not match:
                        continue
                    value = match.group(1).replace(r"\"", '"')
                    for url in URL_RE.findall(value):
                        endpoint_rows.add(("url", url.rstrip(".,;)]}"), class_name, line_number))
                    for ip in IP_RE.findall(value):
                        if all(0 <= int(part) <= 255 for part in ip.split(".")):
                            endpoint_rows.add(("ip", ip, class_name, line_number))
            except OSError:
                pass

    write_csv(
        OUTPUT / "smali_package_counts.csv",
        ["package_prefix", "class_count"],
        [[package, count] for package, count in package_counts.most_common()],
    )
    write_csv(OUTPUT / "smali_classes.csv", ["dex_directory", "class", "path"], class_rows)
    write_csv(OUTPUT / "pairip_classes.csv", ["class", "path"], pairip_rows)
    write_csv(OUTPUT / "game_android_package_classes.csv", ["class", "path"], game_package_rows)
    write_csv(
        OUTPUT / "smali_endpoints.csv",
        ["kind", "value", "class", "line"],
        [list(row) for row in sorted(endpoint_rows)],
    )

    lib_root = DECODED / "config.arm64_v8a/lib/arm64-v8a"
    native_rows = []
    for path in sorted(lib_root.glob("*.so")):
        native_rows.append([path.name, path.stat().st_size, sha256(path), str(path)])
    write_csv(OUTPUT / "native_libraries.csv", ["name", "bytes", "sha256", "path"], native_rows)

    assemblies_path = DECODED / "base/assets/bin/Data/ScriptingAssemblies.json"
    assemblies = json.loads(assemblies_path.read_text(encoding="utf-8"))["names"]
    assembly_rows = []
    for name in assemblies:
        lower = name.lower()
        if name.startswith("Assembly-CSharp"):
            category = "game"
        elif any(term in lower for term in ("mirror", "telepathy", "kcp", "simpleweb")):
            category = "networking"
        elif any(term in lower for term in ("actk", "obfuscat")):
            category = "protection"
        elif any(term in lower for term in ("firebase", "appsflyer", "facebook", "gameanalytics", "googlemobileads")):
            category = "analytics_ads_services"
        elif any(term in lower for term in ("purchasing", "payment")):
            category = "payments"
        elif name.startswith("Unity"):
            category = "unity"
        else:
            category = "third_party_or_custom"
        assembly_rows.append([name, category])
    write_csv(OUTPUT / "scripting_assemblies.csv", ["assembly", "category"], assembly_rows)

    overview = {
        "package": root.attrib.get("package", ""),
        "compile_sdk": root.attrib.get(ANDROID_NS + "compileSdkVersion", ""),
        "application_class": app.attrib.get(ANDROID_NS + "name", "") if app is not None else "",
        "permissions": len(permissions),
        "components": len(component_rows),
        "smali_classes": len(class_rows),
        "top_package_prefixes": package_counts.most_common(30),
        "pairip_classes": len(pairip_rows),
        "game_android_package_classes": len(game_package_rows),
        "native_libraries": len(native_rows),
        "scripting_assemblies": len(assemblies),
        "protection_indicators": dict(protection_hits),
    }
    (OUTPUT / "overview.json").write_text(json.dumps(overview, indent=2), encoding="utf-8")

    report = f"""# Android wrapper and protection analysis

- Package: `{overview['package']}`
- Application class: `{overview['application_class']}`
- Permissions: {overview['permissions']}
- Android components: {overview['components']}
- Smali classes: {overview['smali_classes']}
- Pairip classes: {overview['pairip_classes']}
- Classes under the game Android package: {overview['game_android_package_classes']}
- Native ARM64 libraries: {overview['native_libraries']}
- Unity scripting assemblies: {overview['scripting_assemblies']}

The Android game package contains only generated resource classes (`R`). Gameplay logic is not
implemented in Java/smali; it is compiled into `libil2cpp.so`. The application starts through
`com.pairip.application.Application`, and `libil2cpp.so` depends on `libpairipcore.so`.

Protection indicators include Pairip licensing/signature checks, Google Play Integrity, ACTk
anti-cheat types and OPS Obfuscator. These can interfere with generic IL2CPP recovery tools.

No servers were contacted. Endpoint files contain only strings statically embedded in the client.
"""
    (OUTPUT / "ANDROID_ANALYSIS.md").write_text(report, encoding="utf-8")
    print(json.dumps(overview, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
