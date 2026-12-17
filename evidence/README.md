# Evidence directory

The scripts generate **actual, unmodified command outputs** here after they run on Kali:

- `account_check.txt`: account identity and login shell
- `operations_log.txt`: copy/removal/chmod/restore steps
- `permissions_before_ownership.txt`: initial `ls -l targets.txt`
- `ownership_after.txt`: `ls -l targets.txt` after ownership change
- `workspace_tree.txt`: listing after steps 3-7
- `final_ls_laR.txt`: required final recursive listing
- `commands_used.txt`: command transcription of the scripts executed, to be supplemented with your actual account setup commands and any extras

**These files are not pre-populated with fake results.** Keep screenshots separate in `screenshots/`. If your instructor asks for shell history, you can also run `history -a` and copy the relevant real commands into this folder, without disclosing credentials.
