#!/usr/bin/env bash
# Reuse one workstation bridge. A new process requires the prebuilt operator bundle.
set -eo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
bundle=${SUITABLE_BRIDGE_DIR:-"$root/../.infrastructure"}
if [[ ! -f "$bundle/setup.bash" || ! -f "$bundle/start.bash" ]]; then
    echo 'Set SUITABLE_BRIDGE_DIR to the prepared workstation bridge directory.' >&2
    exit 1
fi
# Import the address only. The inventory uses a clean Jazzy environment.
export ROS_MASTER_URI="$(source "$bundle/setup.bash" && printf '%s' "$ROS_MASTER_URI")"
test -n "$ROS_MASTER_URI"
source "$root/experiment/environment.bash"
cd "$root"
if ! systemctl --user is-active --quiet suit-up-bridge; then
    /usr/bin/python3 locobuky/inventory.py --before
    systemd-run --user --collect --unit=suit-up-bridge --working-directory="$bundle" /bin/bash "$bundle/start.bash"
    sleep 3
fi
systemctl --user is-active --quiet suit-up-bridge
mkdir -p runs
temp=$(mktemp runs/inventory.XXXXXX)
trap 'rm -f -- "$temp"' EXIT
/usr/bin/python3 locobuky/inventory.py > "$temp"
mv -- "$temp" runs/topics.md
echo 'Live ROS 2 checks passed. See runs/topics.md. This check does not verify motion limits.'
