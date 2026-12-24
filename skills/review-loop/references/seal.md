# Seal a pushed branch

Bo can start reviewing as soon as a ready PR changes. Keep a new PR unopened
and an existing PR in draft until the final head is sealed or falls back.

1. Run `roborev-seal --check` once per repo per session. Let the tool handle
   credentials. Never read or print the Vertex key. Before each run, fall back
   if the worktree root already contains a file or symlink named `GEMINI.md`.
   The tool writes and removes that path.
2. In every run, including replacement children, load any draft record from
   the worktree's Git directory (`git rev-parse --absolute-git-dir`, file
   `review-loop-draft.json`). Before changing a ready PR, write the PR URL,
   branch, current head and intent there. Run `gh pr ready "$number" --undo`,
   verify draft status and save the transition event ID before pushing.
   On recovery and before restoring readiness, verify the PR, branch and
   latest draft transition still match. Preserve user drafts. If ownership
   is ambiguous, stop and report it.
3. Push the clean committed branch with an upstream. Use `--force-with-lease`
   only for rewritten history. Run `roborev-seal --base "$base"` with the short
   base branch name, including the parent branch for a stack. Wait for completion.
4. On medium or higher findings, return to the shared fix and re-review loop.
   After testing and committing, **repeat from step 3**. The tool tracks
   failed rounds across runs. After the third failure, address remaining valid
   findings and send the final pushed head to Bo for normal review. Never use
   `--another-round` without an explicit request.
5. Confirm the printed sealed SHA matches the current local and remote head.
   Any subsequent fix or rebase needs a fresh review. For a new PR, return to the
   opening steps in the main skill. For an existing PR, run `gh pr ready "$number"`
   only if this loop made it draft. Clear the record after restoration.
   Check Bo's actual verdict in the outer loop.

If setup, review infrastructure or stamping fails, or findings are disputed
and no fix is warranted, report why and use normal Bo review. Push any tested
fixes and follow the same draft ownership rule. Never manufacture a status or
claim a local pass. If a push fails or the remote head changes unexpectedly,
stop and report the mismatch before publishing.
