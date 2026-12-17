# Linux Task 01 | Secure File Management on Kali Linux

A GitHub-ready repository for completing and documenting **Linux Task 01** on a real Kali Linux machine.

> **Important:** The GitHub Actions workflow only checks the repository files and Bash syntax. It **does not execute the assignment** or create `agent007` on a hosted runner. Complete the practical work on Kali as the required user, and keep actual evidence from that machine.

## Quick start (on Kali Linux)

1. Extract the ZIP. As your **existing administrative account**, open a terminal and run:

   ```bash
   sudo useradd -m -s /bin/bash -G sudo agent007
   sudo passwd agent007
   su - agent007
   ```

   If `agent007` already exists, inspect it before making changes (`id agent007; getent passwd agent007`). Do not rerun `useradd` on an existing account.

2. As **agent007**, put the extracted repository inside `/home/agent007/` so you can write evidence without using root. For example, if the ZIP is in `/home/agent007/Downloads/`:

   ```bash
   cd /home/agent007
   unzip ~/Downloads/linux-task-01-github-workflow.zip
   cd linux-task-01-github-workflow
   bash scripts/01-workspace.sh
   ```

   If your ZIP is somewhere else, use its actual location. `whoami` must print `agent007` before you run the workspace script.

3. **Step 8**, still from the `agent007` shell, run:

   ```bash
   bash scripts/02-ownership-and-evidence.sh
   ```

   This script uses `sudo chown root:root` **only for the required ownership change** and then gathers evidence as `agent007`. You may be prompted for your sudo password.

4. Take real screenshots as `agent007` and place them in `screenshots/`. Recommended captures: `01-account.png`, `02-workspace.png`, `03-permissions.png`, `04-ownership.png`, and `05-final-listing.png`. **No screenshots are supplied or fabricated.**

5. Check the output files under `evidence/`, review `docs/explanation.md`, and update `evidence/commands_used.txt` if you ran additional commands. To submit, include history or commands used, final recursive listing, and the 4-5-line explanation (see checklist).

## Assignment mapping

| Task | Where to complete it | Evidence |
|---|---|---|
| 1-2: create `agent007`, set password, switch user | Manual Kali steps above | `evidence/account_check.txt` |
| 3: create `mission/intel`, `mission/ops/backup` | `scripts/01-workspace.sh` | `evidence/workspace_tree.txt` |
| 4: create 3 files; redirect 3 listings | `scripts/01-workspace.sh` | `/home/agent007/mission/intel/listing{1,2,3}.txt` |
| 5: copy routes, remove keys | `scripts/01-workspace.sh` | `evidence/operations_log.txt` |
| 6: `chmod 640 targets.txt` and verify | `scripts/01-workspace.sh` | `evidence/permissions_before_ownership.txt` |
| 7: delete/recover backup/routes.txt | `scripts/01-workspace.sh` | `evidence/operations_log.txt` |
| 8: root ownership change, observe as agent007 | `scripts/02-ownership-and-evidence.sh` | `evidence/ownership_after.txt` |
| Final submission | `scripts/02-ownership-and-evidence.sh` | `evidence/final_ls_laR.txt`, `evidence/commands_used.txt`, `docs/explanation.md` |

## Expected final state

`/home/agent007/mission/intel/` contains `targets.txt`, `routes.txt`, and `listing1.txt`, `listing2.txt`, `listing3.txt` (but **no `keys.txt`**). `/home/agent007/mission/ops/backup/` contains the restored `routes.txt`. `targets.txt` must have mode `640` and owner `root` after step 8. Captured evidence and screenshots remain in the repository, not in `mission/`.

## GitHub usage

Create a GitHub repository and upload the extracted directory **including its hidden `.github/` folder**. The Actions workflow at `.github/workflows/validate.yml` runs on push, pull request, or manual dispatch. It performs static checks, including `bash -n` and repository layout. It is not proof that the Kali practical has been completed; you must add real evidence before submission.

## Safety and authenticity

- Run practical file operations under `agent007`, not a root shell. Only account provisioning and the requested root ownership change require elevated privileges.
- The script intentionally removes **only** the backup copy at a fixed mission path, then restores it from `intel/routes.txt`.
- Do not commit passwords/private keys. The `keys.txt` task file is an empty placeholder and is deleted during the exercise.
- `evidence/` starts with placeholders; replace them only with real outputs. `screenshots/` starts empty except for its instructions.

## Submission checklist

- [ ] `agent007` has a home directory, Bash shell and sudo-group membership.
- [ ] All requested file operations executed as `agent007`.
- [ ] `listing1.txt`, `listing2.txt`, `listing3.txt` exist inside `mission/intel/`.
- [ ] Restored backup exists, and `keys.txt` no longer exists.
- [ ] `targets.txt` mode is `640`, its final owner is `root`.
- [ ] `evidence/final_ls_laR.txt` is an **actual** capture from Kali.
- [ ] `evidence/commands_used.txt` contains commands actually used (or include `.bash_history`).
- [ ] `docs/explanation.md` contains the required 4-5 lines.
- [ ] Real screenshots are placed in `screenshots/` if required by your instructor.

Original task: `reference/Linux Task 01.pdf`.
