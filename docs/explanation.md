# Required command explanation (5 lines)

1. `useradd` creates a new Linux user account; `-m` creates its home directory and `-s` sets its login shell.
2. In this task, `useradd -m -s /bin/bash -G sudo agent007` creates the account and adds it to the `sudo` supplementary group.
3. `chmod` changes file permission bits; `chmod 640 targets.txt` gives the owner read/write, group read-only, and others no access.
4. `ls -l` shows a detailed listing with permissions, owner, group, file size, and modification information.
5. Reviewing `ls -l` before and after `chown` lets you verify the `targets.txt` permissions and final owner.
