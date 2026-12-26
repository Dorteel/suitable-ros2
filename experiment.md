# Run an experiment

1. Prepare the [robot and bridge](https://github.com/Dorteel/suitable-ros2/tree/suitable-ros2-locobuky/locobuky). Verify movement limits and stopping.
2. On the workstation, choose a unique branch name for each run.

```bash
NAME=suitable-ros2-locobuky-model-01
git clone --single-branch --branch main --no-tags https://github.com/Dorteel/suitable-ros2-experiments.git "$NAME"
cd "$NAME"
git switch -c "$NAME"
```

3. In the [dashboard](https://github.com/Dorteel/suitable-ros2-dashboard#quickstart), select **Connect folder**, paste the path from `pwd` and select **Connect and follow**.
4. Open only this folder in a fresh agent session. Send the contents of `prompt.md`.
5. [Save and evaluate the run](results.md).
