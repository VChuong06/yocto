#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 - <<'PY'
from pathlib import Path
import re
rows = [line.split('|') for line in Path('PROGRESS.md').read_text().splitlines()
        if re.match(r'^\| \d\d \|',line)]
if [row[1].strip() for row in rows] != [f'{i:02}' for i in range(1,46)]:
    raise SystemExit("Cần đủ ngày 01–45 theo thứ tự.")
done = sum(r[3].strip() == 'Đã xong' for r in rows)
path = Path('README.md')
updated,n = re.subn(r'roadmap-\d+%2F45-blue',f'roadmap-{done}%2F45-blue',path.read_text())
if n != 1:
    raise SystemExit("README cần đúng một badge tiến độ.")
path.write_text(updated)
print(f'{done}/45')
PY
