# break-it
A broken Docker lab, made by AI for practice. I found and fixed the 3 bugs.

## Bug 1
- **Error:** `exec: "greet.sh": executable file not found in $PATH`
- **Cause:** the script didn't have the execute permission
- **Fix:** `chmod +x greet.sh`, then rebuild

## Bug 2
- **Error:** `exec /usr/local/bin/greet.sh: no such file or directory`
- **Cause:** the script asked for bash, but alpine only has sh
- **Fix:** changed line 1 to `#!/bin/sh`, then rebuild

## Bug 3
- **Error:** `can't open /data/names.txt: no such file`
- **Cause:** `-v data:/data` uses a Docker volume named data, not my folder
- **Fix:** used the full path that starts with `/`

## What I learned
- checking the permissions first before i execute anything 
- reading the error and finding what it really wants
- checking my step first i can be the problem not the machine
