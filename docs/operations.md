# Install, upgrade and recover Duetto

## Upgrade an existing project

1. Record the current version and installation source. Finish or pause jobs, run `team stop` in the project and confirm that all board writers have exited. Keep external jobs and uncommitted changes accounted for separately.
2. Make a private copy of the entire stopped `.team` directory outside the project. Include WAL files. Keep a separate backup of source files and artifacts.
3. Run `team --update`, or the install command from the [README](../README.md) again.
4. From the project, check `team --version` and `team doctor`. Open the project with `team --resume`. Opening an existing board can migrate it. Check `team status --json`, `team report` and `team restore` for the expected tasks and available backups. Avoid mixed-version writers.

## Recovery

If a pane dies, allow the supervisor time to retry. Check `team diag --json` and `team log` before restarting. Inspect running jobs before repeating any command. For a healthy board, resume the session without replacing data.

For board corruption or a failed upgrade, stop all writers first. Run `team restore` without arguments to list local backups, newest first. Check the timestamp and retain the current directory separately. With approval to replace the board, run `team restore NAME` using the exact listed filename. The command checks the backup, moves the previous database and sidecars into `.team/replaced-YYYYMMDD-HHMMSS/` and copies the selected database into place.

For a downgrade, install the recorded version with `team --update VERSION` (0.8.1 or newer; it also turns updates off) before opening the restored board. Check task owners, recent messages and experiment records against the recovery point. Later changes require manual reconciliation. If the list is empty or integrity checks fail, keep the damaged files and use the offline copy. A board restore leaves Git and external processes untouched.
