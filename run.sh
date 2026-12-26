#!/usr/bin/env bash
# Run in the parent checkout. Only the agent workspace goes to the agent.
set -eo pipefail
cd "$(dirname "$0")"
root=$(pwd -P)
fail() { echo "$*" >&2; exit 1; }
[[ $# -ge 1 && $# -le 2 && $1 =~ ^[a-zA-Z0-9][a-zA-Z0-9._-]*$ && (${2:-} == "" || $2 == --resume) ]] || fail 'Usage: ./run.sh run-01 [--resume]'
name="suitable-ros2-locobuky-$1"
git check-ref-format --branch "$name" >/dev/null
workspace="$(dirname "$root")/$name"
history="$root/history/$name"
pin=$(git rev-parse HEAD:experiment)
for mod in experiment dashboard; do
    [[ -e "$mod/.git" && $(git -C "$mod" rev-parse HEAD) == "$(git rev-parse "HEAD:$mod")" ]] || fail 'Run git submodule update --init --recursive first.'
done
if [[ ${2:-} == --resume ]]; then
    [[ -d "$workspace/.git" && $(git -C "$workspace" branch --show-current) == "$name" ]] || fail 'No matching experiment branch.'
    git -C "$workspace" merge-base --is-ancestor "$pin" HEAD || fail 'Different starter revision.'
else
    [[ ! -e "$workspace" && ! -e "$history" ]] || fail 'Existing run. Use a new model/run name or --resume.'
fi
source experiment/environment.bash
command -v node >/dev/null && command -v npm >/dev/null || fail 'Install Node.js 18.18 or newer and npm.'
if [[ ! -d dashboard/node_modules/n3 ]]; then (cd dashboard && npm ci --ignore-scripts); fi
if [[ ${2:-} != --resume ]]; then
    git clone --single-branch --branch main --no-tags https://github.com/Dorteel/suitable-ros2-experiments.git "$workspace"
    git -C "$workspace" switch -c "$name" "$pin"
fi
for file in room.ply knowledge.ttl; do
    [[ -f "$workspace/submission/$file" && ! -L "$workspace/submission/$file" ]] || fail "Check submission/$file."
done
[[ ! -L "$workspace/submission" ]] || fail 'Use the experiment’s own submission folder.'
printf '\nAgent workspace: %s\nStarting message from prompt.md:\n' "$workspace"
cat "$workspace/prompt.md"
printf '\nLive folder: %s/submission\n' "$workspace"
exec node dashboard/server.js --port "${PORT:-4178}" "$workspace/submission" "$history"
