#!/usr/bin/env python3
"""Export Texture2D and Sprite images from Treasure Hunter Unity assets."""

from __future__ import annotations

import argparse
import csv
import gc
import re
import sys
import traceback
from pathlib import Path

import UnityPy


INVALID_FILENAME = re.compile(r"[^A-Za-z0-9._() -]+")


def safe_name(value: str, fallback: str) -> str:
    value = INVALID_FILENAME.sub("_", value or "").strip(" ._")
    return value[:140] or fallback


def export_source(
    label: str,
    source: Path,
    output_root: Path,
    limit: int | None,
    shard_index: int,
    shard_count: int,
) -> dict[str, int]:
    print(f"[{label}] Loading {source}", flush=True)
    env = UnityPy.load(str(source))
    targets = [obj for obj in env.objects if obj.type.name in {"Texture2D", "Sprite"}]
    if limit is not None:
        targets = targets[:limit]
    targets = [obj for index, obj in enumerate(targets) if index % shard_count == shard_index]

    counts = {"Texture2D": 0, "Sprite": 0, "skipped": 0, "errors": 0}
    suffix = f".part{shard_index}" if shard_count > 1 else ""
    manifest_path = output_root / label / f"manifest{suffix}.csv"
    errors_path = output_root / label / f"errors{suffix}.log"
    manifest_path.parent.mkdir(parents=True, exist_ok=True)

    with manifest_path.open("w", newline="", encoding="utf-8") as manifest, errors_path.open(
        "w", encoding="utf-8"
    ) as errors:
        writer = csv.writer(manifest)
        writer.writerow(
            ["type", "asset_file", "path_id", "name", "width", "height", "output_file"]
        )

        total = len(targets)
        last_assets_file = None
        print(f"[{label}] Found {total} Texture2D/Sprite objects", flush=True)
        for index, obj in enumerate(targets, start=1):
            kind = obj.type.name
            try:
                if last_assets_file is not None and obj.assets_file is not last_assets_file:
                    cache = getattr(last_assets_file, "_cache", None)
                    if cache is not None:
                        cache.clear()
                last_assets_file = obj.assets_file
                data = obj.read()
                name = safe_name(getattr(data, "m_Name", ""), f"unnamed_{kind.lower()}")
                asset_name = safe_name(getattr(obj.assets_file, "name", ""), "unknown_asset")
                destination_dir = output_root / label / ("textures" if kind == "Texture2D" else "sprites")
                destination_dir /= asset_name
                destination_dir.mkdir(parents=True, exist_ok=True)
                destination = destination_dir / f"{name}__{obj.path_id}.png"
                if destination.exists() and destination.stat().st_size > 0:
                    from PIL import Image

                    with Image.open(destination) as existing_image:
                        width, height = existing_image.size
                    counts["skipped"] += 1
                else:
                    image = data.image
                    if image is None:
                        raise ValueError("UnityPy returned no image")
                    image.save(destination, format="PNG", compress_level=1)
                    width, height = image.size
                    image.close()

                writer.writerow(
                    [kind, asset_name, obj.path_id, getattr(data, "m_Name", ""), width, height, destination]
                )
                counts[kind] += 1
            except Exception as exc:
                counts["errors"] += 1
                errors.write(
                    f"{kind}\t{getattr(obj.assets_file, 'name', '')}\t{obj.path_id}\t"
                    f"{type(exc).__name__}: {exc}\n"
                )
                errors.write(traceback.format_exc() + "\n")

            if index % 250 == 0 or index == total:
                print(
                    f"[{label}] {index}/{total} | textures={counts['Texture2D']} "
                    f"sprites={counts['Sprite']} skipped={counts['skipped']} errors={counts['errors']}",
                    flush=True,
                )

        if last_assets_file is not None:
            cache = getattr(last_assets_file, "_cache", None)
            if cache is not None:
                cache.clear()

    del targets
    del env
    gc.collect()
    return counts


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--analysis-root",
        type=Path,
        default=Path("/home/thanh/Documents/1.Projects/assets-ths/analysis/TreasureHunter_analysis"),
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("/home/thanh/Documents/1.Projects/assets-ths/exports/TreasureHunter_UnityPy_images"),
    )
    parser.add_argument("--source", choices=("all", "unity_data", "addressables"), default="all")
    parser.add_argument("--limit", type=int, help="Only export the first N objects from each source")
    parser.add_argument("--shard-index", type=int, default=0)
    parser.add_argument("--shard-count", type=int, default=1)
    args = parser.parse_args()

    if not 0 <= args.shard_index < args.shard_count:
        parser.error("--shard-index must be between 0 and --shard-count - 1")

    sources = {
        "unity_data": args.analysis_root / "decoded/base/assets/bin/Data",
        "addressables": args.analysis_root / "decoded/base/assets/aa/Android",
    }
    selected = sources.items() if args.source == "all" else [(args.source, sources[args.source])]
    args.output.mkdir(parents=True, exist_ok=True)

    summary = []
    for label, source in selected:
        if not source.exists():
            print(f"Missing source: {source}", file=sys.stderr)
            return 2
        counts = export_source(
            label, source, args.output, args.limit, args.shard_index, args.shard_count
        )
        summary.append((label, counts))

    suffix = f".part{args.shard_index}" if args.shard_count > 1 else ""
    summary_path = args.output / f"summary{suffix}.txt"
    with summary_path.open("w", encoding="utf-8") as output:
        for label, counts in summary:
            line = (
                f"{label}: textures={counts['Texture2D']}, sprites={counts['Sprite']}, "
                f"skipped={counts['skipped']}, errors={counts['errors']}"
            )
            print(line, flush=True)
            output.write(line + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
