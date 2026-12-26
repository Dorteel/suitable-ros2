#!/usr/bin/env bash
# Run in the parent checkout. Only the sibling game folder goes to the agent.
set -eo pipefail
cd "$(dirname "$0")"
root=$(pwd -P)
fail() { echo "$*" >&2; exit 1; }
[[ $# -ge 1 && $# -le 2 && $1 =~ ^[a-zA-Z0-9][a-zA-Z0-9._-]*$ && (${2:-} == "" || $2 == --resume) ]] || fail 'Usage: ./game.sh claude-opus [--resume]'
name="suitable-ros2-locobuky-$1"
git check-ref-format --branch "$name" >/dev/null
game="$(dirname "$root")/$name"
history="$root/history/$name"
pin=$(git rev-parse HEAD:experiment)
for mod in experiment dashboard; do
    [[ -e "$mod/.git" && $(git -C "$mod" rev-parse HEAD) == "$(git rev-parse "HEAD:$mod")" ]] || fail 'Run git submodule update --init --recursive first.'
done
if [[ ${2:-} == --resume ]]; then
    [[ -d "$game/.git" && $(git -C "$game" branch --show-current) == "$name" ]] || fail 'No matching game branch.'
    git -C "$game" merge-base --is-ancestor "$pin" HEAD || fail 'Different starter revision.'
else
    [[ ! -e "$game" && ! -e "$history" ]] || fail 'Existing run. Use a new model/run name or --resume.'
fi
source experiment/environment.bash
command -v node >/dev/null && command -v npm >/dev/null || fail 'Install Node.js 18.18 or newer and npm.'
if [[ ! -d dashboard/node_modules/n3 ]]; then (cd dashboard && npm ci --ignore-scripts); fi
if [[ ${2:-} != --resume ]]; then
    git clone --single-branch --branch main https://github.com/Dorteel/suitable-ros2-experiments.git "$game"
    git -C "$game" switch -c "$name" "$pin"
fi
for file in room.ply knowledge.ttl; do
    [[ -f "$game/submission/$file" && ! -L "$game/submission/$file" ]] || fail "Check submission/$file."
done
[[ ! -L "$game/submission" ]] || fail 'Use the game’s own submission folder.'
printf '\nClaude workspace: %s\nStarting message from prompt.md:\n' "$game"
cat "$game/prompt.md"
printf '\nLive folder: %s/submission\n' "$game"
exec node dashboard/server.js --port "${PORT:-4178}" "$game/submission" "$history"
