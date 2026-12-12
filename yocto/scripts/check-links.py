"""Check relative inline links outside fenced code in repository Markdown."""
from pathlib import Path
import re
from urllib.parse import unquote, urlsplit

root = Path(__file__).resolve().parents[1]
errors = []
count = 0
for doc in root.rglob("*.md"):
    if set(doc.relative_to(root).parts) & {".git", "build", "downloads", "sstate-cache", "tmp"}:
        continue
    fence = None
    for number, line in enumerate(doc.read_text(encoding="utf-8").splitlines(), 1):
        start = re.match(r"^\s*(`{3,}|~{3,})", line)
        if start:
            mark = start.group(1)
            if fence is None:
                fence = mark
            elif mark.startswith(fence):
                fence = None
            continue
        if fence:
            continue
        for raw in re.findall(r"\]\(([^)]+)\)", line):
            link = urlsplit(raw.strip().strip("<>"))
            if link.scheme or link.netloc or not link.path:
                continue
            target = (doc.parent / unquote(link.path)).resolve()
            count += 1
            if not target.is_relative_to(root) or not target.exists():
                errors.append(f"{doc.relative_to(root)}:{number} -> {raw}")
print(f"{count} local paths checked")
if errors:
    raise SystemExit("\n".join(errors))
