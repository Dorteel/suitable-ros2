# Running a Suit Up game

The operator uses this repository. The agent gets a separate clone of the starter. The parent pins the starter and dashboard versions so another operator can reproduce the setup.

## Prepare the workspace

Follow the [README](README.md#start-a-game) once. For another game, run the last three commands from the parent repository with a new name. Use `suitable-ros2-locobuky-<model>` and append a run number for repeats. The folder and its branch share that name.

Record the model, settings, computer, room, robot, starting position, heading and camera angles. Save the output of these commands with the run record.

```bash
git rev-parse HEAD
git submodule status
git -C "../$NAME" status --short --branch
```

Keep the parent, other runs, operator credentials and scoring material outside the agent's accessible workspace. A separate clone keeps those files out of the working directory. Limit filesystem and network access separately if the game requires isolation.

## Prepare the robot

- The operator supplies a camera-equipped robot, working ROS 2 interfaces and a development environment. The starter uses ROS 2 Jazzy, Fast DDS and domain 42.
- Start the drivers and any required bridge. Confirm fresh images and motion feedback. Record available sensors and known limitations.
- Mark the starting pose. Verify the independent movement limits and stop procedure under supervision before enabling motion. Only in-place turns and camera pan and tilt are allowed.

## Watch the game

Use a separate terminal at the parent root with the same `NAME`. The [dashboard guide](https://github.com/Dorteel/suitable-ros2-dashboard/blob/main/GUIDE.md) lists its prerequisites.

```bash
source experiment/environment.bash
cd dashboard
npm ci --ignore-scripts
npm start -- "../../$NAME/submission" "../history/$NAME"
```

Open [the dashboard](http://127.0.0.1:4177/) and check that the new archive is empty. Open only the named game folder in a fresh agent session. Send the contents of its `prompt.md` as the first message and start timing. The pilot has no deadline. Supervise the robot and record any intervention.

## Save the game

At completion or an operator stop, end robot access and record the time and reason. Keep the final code, map, graph, logs and snapshots privately. From the parent root, inspect the changes before committing.

```bash
git -C "../$NAME" status --short
git -C "../$NAME" add -- src/suit_up submission
git -C "../$NAME" diff --cached --stat
```

Review the staged files, including any room data. Add any other intended files explicitly. Skip the commit if all changes are already committed. The fetch copies the result to a local branch of the parent without changing either repository's `main`.

```bash
git -C "../$NAME" commit -m "Complete $NAME"
git fetch --no-tags "../$NAME" "refs/heads/$NAME:refs/heads/$NAME"
git log -1 --oneline "$NAME"
```

Keep results local during comparisons. For a branch cleared for public release, review the entire history for credentials, images and private room data before running `git push -u origin "$NAME"` from the parent. The starter stays clean.

## Evaluate

Score the architecture, segmented 3D map and linked knowledge graph separately. Record elapsed time, cost and human interventions alongside the scores. Restore the same conditions before repeating the game.
