#!/usr/bin/env bash
# Run the mint-to-do choices: remove the listed packages, then install the rest.
# Does not install snaps and does not touch Mint's nosnap block.
set -euo pipefail

root_dir=$(CDPATH='' cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
choices_dir=${root_dir}/mint-choices

"${choices_dir}/mint-remove.sh"
"${choices_dir}/mint-install.sh"
