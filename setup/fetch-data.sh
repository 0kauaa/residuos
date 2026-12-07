#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

"$SCRIPT_DIR/fetch-img-data.sh"
"$SCRIPT_DIR/fetch-vid-data.sh"
"$SCRIPT_DIR/unzip-img-data.sh"
"$SCRIPT_DIR/unzip-vid-data.sh"
