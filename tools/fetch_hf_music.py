#!/usr/bin/env python3
"""Fetch the CC-BY-4.0 Mammoth track using Hugging Face's OpenGameArt metadata."""
from __future__ import annotations

import json
import pathlib
import shutil
import subprocess
import sys
import tempfile
import urllib.request
import zipfile

DATASET = "nyuuzyou/OpenGameArt-Mixed-Licenses"
METADATA_URL = f"https://huggingface.co/datasets/{DATASET}/resolve/main/Music.jsonl.zst"
OUTPUT = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else "game/audio/mammoth.ogg")
SUPPORTED = {".ogg", ".oga", ".mp3", ".wav", ".flac", ".xm", ".mod", ".it", ".s3m", ".zip"}


def fetch(url: str, destination: pathlib.Path) -> None:
    request = urllib.request.Request(url, headers={"User-Agent": "PVUL-Ridge-Rush-Build/1.0"})
    with urllib.request.urlopen(request, timeout=90) as response, destination.open("wb") as target:
        shutil.copyfileobj(response, target)


def extract_audio(source: pathlib.Path, folder: pathlib.Path) -> pathlib.Path:
    if source.suffix.lower() != ".zip":
        return source
    with zipfile.ZipFile(source) as archive:
        candidates = [
            name for name in archive.namelist()
            if pathlib.PurePosixPath(name).suffix.lower() in SUPPORTED - {".zip"}
            and not name.startswith("/") and ".." not in pathlib.PurePosixPath(name).parts
        ]
        if not candidates:
            raise RuntimeError("The selected Mammoth archive contains no supported audio/module file.")
        name = sorted(candidates)[0]
        extracted = folder / pathlib.Path(name).name
        with archive.open(name) as src, extracted.open("wb") as dst:
            shutil.copyfileobj(src, dst)
        return extracted


def main() -> None:
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="pvul-hf-music-") as temp_name:
        temp = pathlib.Path(temp_name)
        metadata = temp / "Music.jsonl.zst"
        fetch(METADATA_URL, metadata)
        raw = subprocess.run(["zstd", "-dc", str(metadata)], check=True, capture_output=True, text=True).stdout
        records = [json.loads(line) for line in raw.splitlines() if line.strip()]
        matches = [
            row for row in records
            if str(row.get("title", "")).strip().lower() == "mammoth"
            and "congusbongus" in str(row.get("author", "")).lower()
            and any("CC-BY" in str(lic).upper() for lic in row.get("licenses", []))
        ]
        if not matches:
            raise RuntimeError("Mammoth by congusbongus with CC-BY attribution was not found in the selected Hugging Face dataset.")
        row = matches[0]
        files = row.get("files", [])
        candidates = [
            item for item in files
            if pathlib.PurePosixPath(str(item.get("name", ""))).suffix.lower() in SUPPORTED
            and item.get("url")
        ]
        if not candidates:
            raise RuntimeError("The Hugging Face metadata entry has no downloadable audio file.")
        asset = candidates[0]
        downloaded = temp / pathlib.Path(str(asset["name"])).name
        fetch(str(asset["url"]), downloaded)
        source = extract_audio(downloaded, temp)
        if source.suffix.lower() in {".ogg", ".oga"}:
            shutil.copyfile(source, OUTPUT)
        else:
            subprocess.run([
                "ffmpeg", "-hide_banner", "-loglevel", "error", "-y",
                "-i", str(source), "-vn", "-c:a", "libvorbis", "-q:a", "5",
                "-ac", "2", "-ar", "44100", str(OUTPUT)
            ], check=True)
        if not OUTPUT.exists() or OUTPUT.stat().st_size < 4096:
            raise RuntimeError("Downloaded soundtrack is empty or unexpectedly small.")
        attribution = {
            "dataset": DATASET,
            "title": row.get("title"),
            "author": row.get("author"),
            "source": row.get("url"),
            "license": row.get("licenses"),
            "downloaded_file": asset.get("name"),
            "converted_to": "OGG Vorbis" if source.suffix.lower() not in {".ogg", ".oga"} else "Original OGG Vorbis",
        }
        (OUTPUT.parent / "mammoth-attribution.json").write_text(json.dumps(attribution, indent=2), encoding="utf-8")
        print(json.dumps(attribution, indent=2))
        print(f"Bundled soundtrack: {OUTPUT} ({OUTPUT.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
