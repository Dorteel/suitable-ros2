# Results

End robot access. Record the model, settings, starting pose, elapsed time, cost and interventions. Score the architecture, segmented map and linked graph separately.

From the parent repository, use the same run name and review the files.

```bash
NAME=suitable-ros2-locobuky-run-01
git -C "../$NAME" status --short
git -C "../$NAME" add -- src/suit_up submission
git -C "../$NAME" diff --cached --stat
```

Skip the commit if all changes are already committed. Import the run as a local branch.

```bash
git -C "../$NAME" commit -m "Complete $NAME"
git fetch --no-tags "../$NAME" "refs/heads/$NAME:refs/heads/$NAME"
```

Keep room data and snapshots private. The [dashboard](https://github.com/Dorteel/suitable-ros2-dashboard/blob/main/GUIDE.md) saves snapshots in `history/$NAME/`. Reopen the timeline with `./run.sh run-01 --resume`.
