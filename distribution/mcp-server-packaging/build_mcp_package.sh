#!/usr/bin/env bash
# Build the `paara-connector-audit` PyPI distributions (MCP server)
# from the kit's mcp-server/ sources, without modifying them.
#
# The single-file server (mcp-server/paara_mcp_server.py) is staged
# into a package `paara_connector_audit/` as server.py, alongside its
# data/coding-sheet.csv (which the server locates relative to its own
# file), __init__.py, __main__.py, the packaging pyproject.toml and a
# dedicated README. Output goes to <repo>/dist-mcp/.
#
# Usage:
#   PYTHON=/path/to/python-with-build ./build_mcp_package.sh
# Requires: the `build` package installed in $PYTHON (default python3).
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"
PYTHON="${PYTHON:-python3}"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

PKG="$STAGE/paara_connector_audit"
mkdir -p "$PKG/data"
cp "$REPO/mcp-server/paara_mcp_server.py" "$PKG/server.py"
cp "$REPO/mcp-server/data/coding-sheet.csv" "$PKG/data/coding-sheet.csv"
cp "$HERE/__init__.py" "$HERE/__main__.py" "$PKG/"
cp "$HERE/pyproject.toml" "$HERE/README.md" "$STAGE/"
cp "$REPO/LICENSE" "$STAGE/"

mkdir -p "$REPO/dist-mcp"
"$PYTHON" -m build --outdir "$REPO/dist-mcp" "$STAGE"
echo "Built into $REPO/dist-mcp/"
