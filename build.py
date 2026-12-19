"""Build the offline Syntax42 web app and data bundle from catalog.json and deck/."""
from pathlib import Path
import json


def build() -> int:
    root = Path(__file__).resolve().parent
    try:
        cards = json.loads((root / "catalog.json").read_text(encoding="utf8"))
    except json.JSONDecodeError as exc:
        raise ValueError(f"Invalid catalog.json: {exc}") from exc
    if not isinstance(cards, list):
        raise ValueError("catalog.json must contain a JSON array")

    for index, row in enumerate(cards):
        if not isinstance(row, list) or len(row) < 4:
            raise ValueError(f"Invalid catalog row {index}: expected [name, path, color, extensions]")
        name, rel_path, color, extensions = row[:4]
        if not all(isinstance(value, str) for value in (name, rel_path, color)):
            raise ValueError(f"Invalid catalog row {index}: name, path, and color must be strings")
        if not isinstance(extensions, list) or not all(isinstance(extension, str) for extension in extensions):
            raise ValueError(f"Invalid catalog row {index}: extensions must be an array of strings")

    names = {row[0] for row in cards}
    assert len(cards) == len(names), "Duplicate language names in catalog.json"

    deck_files = {p.relative_to(root).as_posix() for p in (root / "deck").glob("*/*") if p.is_file()}
    catalog_files = {row[1] for row in cards}
    assert catalog_files == deck_files, (
        f"Mismatch between catalog.json and deck/: "
        f"missing={sorted(catalog_files - deck_files)}, extra={sorted(deck_files - catalog_files)}"
    )

    enriched = []
    for row in cards:
        name, rel_path, color, extensions = row[:4]
        group = row[4] if len(row) > 4 else ""
        code = (root / rel_path).read_text(encoding="utf8").rstrip()
        assert code, f"Empty source file: {rel_path}"
        enriched.append([name, rel_path, color, extensions, code, group])

    payload = json.dumps(enriched, ensure_ascii=False).replace("<", r"\u003c")
    (root / "web").mkdir(exist_ok=True)
    (root / "web" / "data.js").write_text(
        f"window.SYNTAX42_CARDS = {payload};\n",
        encoding="utf8",
        newline="\n",
    )

    template = (root / "game.html").read_text(encoding="utf8")
    styles = (root / "web" / "styles.css").read_text(encoding="utf8")
    app_js = (root / "web" / "app.js").read_text(encoding="utf8")

    offline_html = (
        template
        .replace('<link rel="stylesheet" href="web/styles.css">', f"<style>\n{styles}\n</style>")
        .replace(
            '<script src="web/data.js"></script>\n  <script src="web/app.js"></script>',
            f"<script>\nwindow.SYNTAX42_CARDS = {payload};\n{app_js}\n</script>",
        )
    )
    (root / "index.html").write_text(offline_html, encoding="utf8", newline="\n")
    return len(enriched)


if __name__ == "__main__":
    count = build()
    print(f"Built web/data.js and offline index.html for {count} programming languages.")
