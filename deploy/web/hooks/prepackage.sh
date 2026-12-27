#!/usr/bin/env sh
set -eu
script_dir=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
exec pwsh -NoProfile -File "$script_dir/prepackage.ps1"
