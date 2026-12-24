# Refine locally

Run the review from the worktree. Set `base` to the short base branch name.

```sh
roborev review --branch --base "origin/$base" --wait
```

Capture the verdict and the job ID from the output, including on a nonzero exit.
A failed review returns to the shared fix and re-review loop. Keep fixes local
and repeat this command against the same base after each batch. When a panel is
configured, use the parent verdict. A passing commit review covers only that
commit.

Allow at most five full branch passes per wave. Stop and report a tool error,
a stalled review, or a fifth failure with outstanding findings. Push only after
a pass on the final head. The calling agent owns fixes throughout, so don't
start a second loop with `roborev refine`.
