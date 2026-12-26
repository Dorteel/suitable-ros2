# Save and evaluate a run

Each branch in `suitable-ros2-experiments` records one experiment. Keep `main` clean.

From the agent workspace, check the branch and review the files before committing.

```bash
git status --short --branch
git add -- src/suit_up submission
git diff --cached --stat
git commit -m "Complete $(git branch --show-current)"
```

Keep runs local until comparisons finish. The repository is public. Review the full branch for private data before publishing it with `git push -u origin HEAD`.

Use `suitable-ros2` for analysis and evaluation. Record the branch, commit, model, settings and starting conditions. Score the architecture, map and knowledge graph separately. Report elapsed time, cost and interventions.
