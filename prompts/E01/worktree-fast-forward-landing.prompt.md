Follow-up to [worktree-fast-forward](worktree-fast-forward.prompt.md). Keeping the worktree branch caught up is half of it.
I want main itself to stay linear: no merge commits on main, ever.

- Work lands on main by fast-forward only.
- Right before landing, fetch again and rebase onto `origin/main`. Another worktree may have landed in the meantime.
- Direct push: `git push origin HEAD:main`, which git refuses unless it fast-forwards. Never force-push main.
- Pull request: merge with rebase only. Never the "Create a merge commit" button. No squash either, keep the commits as written.
- If the landing is refused because main moved, rebase and try again. If the rebase conflicts, stop and tell me.
- After landing, confirm `git rev-list --merges` shows no new merge commits on main.

Tell me which GitHub settings back this up (linear history on main, rebase merge as the only allowed method) so I can turn them on myself.
