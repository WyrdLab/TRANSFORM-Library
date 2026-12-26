#!/bin/sh
# run.sh [output folder] [page ...]: builds the website; needs data/ (tools/interface.py, tools/evidence.py)
cd "$(dirname "$0")" && exec uv run --quiet --no-project --with pyyaml --with markdown --with latex2mathml python build.py "$@"
