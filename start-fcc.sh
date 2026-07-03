#!/bin/bash
set -e
export PATH="$HOME/.local/bin:$HOME/workspace/.local/bin:$PATH"
cd "$(dirname "$(readlink -f "$0")")/free-claude-code"
exec uv run uvicorn server:app --host 0.0.0.0 --port "${PORT:-8099}" --timeout-graceful-shutdown 5
