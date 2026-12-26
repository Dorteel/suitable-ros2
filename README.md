# Suit Up

Can an AI agent build and operate its own cognitive architecture to map a room?

[Experiment guide](experiment.md) · [Agent starter](https://github.com/Dorteel/suitable-ros2-experiments) · [Dashboard](https://github.com/Dorteel/suitable-ros2-dashboard)

## Start a game

Replace `claude-opus` with the model name. Run these commands from the parent directory of your projects.

```bash
git clone --recurse-submodules https://github.com/Dorteel/suitable-ros2.git
cd suitable-ros2
NAME=suitable-ros2-locobuky-claude-opus
git clone --single-branch --branch main https://github.com/Dorteel/suitable-ros2-experiments.git "../$NAME"
git -C "../$NAME" switch -c "$NAME" "$(git rev-parse HEAD:experiment)"
```

[Prepare the robot](experiment.md#prepare-the-robot). Open only `../$NAME` in a fresh agent session and send its `prompt.md` verbatim.
After the game, [save the work on a separate branch](experiment.md#save-the-game).
