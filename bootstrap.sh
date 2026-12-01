#!/usr/bin/env bash
# bootstrap.sh <repo-name> [description]
# Creates a new local repo folder with README, MIT LICENSE, .gitignore and git init.
set -euo pipefail

name="${1:?usage: bootstrap.sh <repo-name> [description]}"
desc="${2:-TODO: one-line description}"
year="$(date +%Y)"

if [ -e "$name" ]; then
  echo "error: '$name' already exists" >&2
  exit 1
fi

mkdir -p "$name"
cd "$name"
git init -q -b main

cat > README.md <<EOF
# $name

$desc

## Installation

\`\`\`bash
# TODO
\`\`\`

## Usage

\`\`\`bash
# TODO
\`\`\`

## Contributing

Issues and pull requests are welcome. Please open an issue first for larger changes.

## License

MIT. See [LICENSE](LICENSE).
EOF

cat > LICENSE <<EOF
MIT License

Copyright (c) $year [your name]

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF

cat > .gitignore <<'EOF'
.DS_Store
.env
node_modules/
__pycache__/
*.log
EOF

echo "Created $name (git initialised on main). Next: edit README, then gh repo create."
