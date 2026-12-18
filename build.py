"""Rebuild the offline game and linked README from the source deck."""
from pathlib import Path
import json

root = Path(__file__).resolve().parent
cards = json.loads((root / "catalog.json").read_text(encoding="utf8"))
assert len(cards) == len({row[0] for row in cards}) == 589
assert {row[1] for row in cards} == {p.relative_to(root).as_posix() for p in (root / "deck").glob("*/*")}
links = []
for card in cards:
    name, path, color, extensions = card
    clue = (root / path).read_text(encoding="utf8").rstrip()
    assert clue, path
    card.append(clue)
    links.append(f"[{name}]({path})")
payload = json.dumps(cards, ensure_ascii=False).replace("<", r"\u003c")
page = (root / "game.html").read_text(encoding="utf8").replace("/*CARDS*/[]", payload)
(root / "index.html").write_text(page, encoding="utf8")
head = (root / "README.md").read_text(encoding="utf8").split("<!-- deck -->")[0]
(root / "README.md").write_text(head + "<!-- deck -->\n\n" + " · ".join(links) + "\n", encoding="utf8")

# One stripe per catalog entry, using the registry color if available.
stripes = ''.join(f'<rect x="{i}" width="1" height="12" fill="{row[2]}"/>' for i,row in enumerate(cards))
(root / 'languages.svg').write_text(
    f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {len(cards)} 12" width="1178" shape-rendering="crispEdges">{stripes}</svg>\n',
    encoding='utf8')
