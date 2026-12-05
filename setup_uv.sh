#!/bin/bash
# Create the FlatCAM environment (.venv-uv) with uv: a uv-managed Python 3.8
# and the pinned dependencies of requirements-uv.txt.
# uv: https://docs.astral.sh/uv/
set -e
cd "$(dirname "$0")"

uv python install 3.8
uv venv --python "$(uv python find --managed-python 3.8)" .venv-uv
VIRTUAL_ENV=.venv-uv uv pip install -r requirements-uv.txt

echo "Done: launch FlatCAM with ./run_uv.sh"
