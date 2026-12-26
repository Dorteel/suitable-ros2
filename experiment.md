# Running a Suit Up game

The operator uses this repository. The agent gets a separate clone of the starter. The parent pins the starter and dashboard versions so another operator can reproduce the setup.

## Prepare the workspace

Use Git, Node.js 18.18 or newer, npm and a ROS 2 Jazzy workstation. Give the agent only the new game folder.

### LoCoBuky example

Follow the [robot setup](https://github.com/Dorteel/suitable-ros2/tree/suitable-ros2-locobuky/locobuky). In an SSH terminal on the robot, run `~/suitable.sh` under supervision and keep the login open. On the workstation, clone beside the prepared `.infrastructure` directory. Replace `claude-opus` with your model and run name.

```bash
git clone --recurse-submodules --branch suitable-ros2-locobuky https://github.com/Dorteel/suitable-ros2.git
cd suitable-ros2
./locobuky/bridge.sh && ./game.sh claude-opus
```

The launcher creates a separate game branch at the pinned starter revision and starts the dashboard. Leave the terminal running. For another game, repeat the last command with a fresh name. To resume the same dashboard and archive, run `./game.sh claude-opus --resume` from the same checkout.

In another terminal at the parent root, set the matching name for recording and saving.

```bash
NAME=suitable-ros2-locobuky-claude-opus
```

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

The launcher runs `npm ci --ignore-scripts` in the dashboard submodule on first use. It watches the absolute path of the new workspace’s `submission/` directory and archives snapshots in `history/$NAME/` outside the agent’s workspace. The dashboard reads ROS 2 interfaces from domain 42. The room and graph are local files.

1. Open [the game dashboard](http://127.0.0.1:4178/). Verify the path in the header. To use an already running dashboard instead, click **Connect folder**, paste the full workspace path and click **Connect and follow**. Use one dashboard per archive.
2. Open only the printed game directory in a fresh agent session. Paste `prompt.md` verbatim as the first message and start timing. The pilot has no deadline. Supervise the robot and record any intervention.
3. Each agent checkpoint closes `room.ply` and `knowledge.ttl` and touches `ready` last. The server polls every 1.5 seconds and the page refreshes every 2.5 seconds. Updates can take about four seconds. Very rapid writes can merge. Identical pairs are skipped.
4. The dashboard checks file stability and rejects references to missing map segments. It keeps the previous snapshot on failure. Check the warning, file names and marker if updates stop. **Take snapshot** captures a stable pair manually.
5. Use **Live run** and **Latest** to follow changes. Move the slider to review history. Closing the page leaves recording active while the server runs.

The [dashboard guide](https://github.com/Dorteel/suitable-ros2-dashboard/blob/main/GUIDE.md) describes the file formats. A separate workstation needs a synchronized local copy of the files, with the ready marker copied last.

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
