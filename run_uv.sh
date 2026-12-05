#!/bin/bash
# Launch FlatCAM with the environment created by setup_uv.sh (.venv-uv).
cd "$(dirname "$0")"
PY_BASE=$(.venv-uv/bin/python -c "import sys; print(sys.base_prefix)")
# uv's standalone Python does not find its bundled Tcl/Tk by itself (needed by the FlatCAM TCL shell)
export TCL_LIBRARY="$PY_BASE/lib/tcl8.6"
export TK_LIBRARY="$PY_BASE/lib/tk8.6"
exec .venv-uv/bin/python FlatCAM.py "$@"
