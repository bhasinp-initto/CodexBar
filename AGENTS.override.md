# Personal dashboard fork

Read [AGENTS.md](AGENTS.md) for the upstream build, test, and credential-handling instructions. This file adds the Git workflow for `bhasinp-initto/CodexBar`. The `docs/FORK_*.md` files describe an older fork.

## Start a session

Run `git status --short --branch` and `git remote -v`. The working branch is `personal/dashboard`. Push personal commits to `origin` (`bhasinp-initto/CodexBar`) and fetch upstream changes from `upstream` (`steipete/CodexBar`). Keep `main` available as an upstream baseline. In a fresh clone of the fork, add the missing upstream remote with `git remote add upstream https://github.com/steipete/CodexBar.git`. Use `git switch --track origin/personal/dashboard` if the branch exists only on the remote.

## Bring in upstream changes

Sync before starting dashboard changes or when the owner asks for an update. Check for an unfinished merge or local edits first. Preserve any work in progress before switching branches or merging.

```sh
git switch personal/dashboard
git fetch origin
git merge --ff-only origin/personal/dashboard
git fetch upstream
git log --oneline HEAD..upstream/main
git merge upstream/main
```

If the fast-forward step reports divergence, inspect both histories and reconcile the fork branch first. A normal merge preserves the published dashboard commits. If upstream and the fork edited the same lines, review each affected file against both parents and preserve both upstream fixes and the dashboard behavior. Stage resolved paths by name and finish with `git merge --continue`. Keep published history intact.

Review `git diff --stat upstream/main...HEAD` to see what the fork adds. For dashboard code changes, run the focused web UI suite (`make test-fast FILTER=CLIServeWebUITests`) and the checks in AGENTS.md. Verify `git merge-base --is-ancestor upstream/main HEAD` after the merge, then `git push origin personal/dashboard`.

## Keep dashboard changes easy to merge

The web UI for `codexbar serve` lives in [CLIServeWebUI.swift](Sources/CodexBarCLI/CLIServeWebUI.swift) and [CLIServeWebUI+HTML.swift](Sources/CodexBarCLI/CLIServeWebUI+HTML.swift). Prefer separate files for substantial fork-specific presentation code and a small, explicit integration point in the existing renderer. Reuse the [dashboard API](docs/dashboard-api.md) and its fixtures. Keep upstream merges separate from feature commits so a future agent can review the fork's changes independently. Update this guide when branch names, remotes, or the integration workflow change.
