# Running a Suit Up game

The operator uses this repository. The agent gets a separate clone of the starter. The parent pins the starter and dashboard versions so another operator can reproduce the setup.

## Prepare the workspace

The [README](README.md) starts Claude’s workspace and the dashboard. Use the LoCoBuky branch for the matching robot launchers. The operator keeps that checkout open and gives Claude only the separate game folder.

For example, `./game.sh claude-opus` creates the following workspace. In a separate terminal at the parent root set the same name for all recording and saving commands.

```bash
NAME=suitable-ros2-locobuky-claude-opus
```

The launcher clones the starter’s main branch and creates a local branch at the revision pinned by this parent. For repeats append a number to the model name. To reconnect after closing the server, run `./game.sh claude-opus --resume`. Reuse the same operator checkout to retain the archive.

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

The launcher runs `npm ci --ignore-scripts` in the dashboard submodule on first use. It watches the absolute path of the new workspace’s `submission/` directory and archives snapshots in `history/$NAME/` outside Claude’s workspace. The dashboard reads ROS 2 interfaces from domain 42. The room and graph are local files.

1. Open [the game dashboard](http://127.0.0.1:4178/). Verify the path in the header. To use an already running dashboard instead, click **Connect folder**, paste the full workspace path and click **Connect and follow**. Use one dashboard per archive.
2. Open the printed game directory in Claude. Paste `prompt.md` verbatim as the first message and start timing. The pilot has no deadline. Supervise the robot and record any intervention.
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
