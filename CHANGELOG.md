# Changelog

## 1.9.0

- A command whose program is not installed is no longer offered to run (it ended in "command not found", exit 127): manual says what is missing and how to get it
- Installed tools have a new row, "help of your version": it shows the tool's own `--help`. The examples come from tldr and can be older than your version; when one fails, manual points there
- Pages about a part of a program (`git commit`, `docker run`) say installed when the program is, and install the right package
- `explain` reads a line as the shell does: quotes, `a;b`, `a|b`, `>file`, `$(…)`, comments, `VAR=x command`, `/bin/ls`, loops, `sudo -u user`, `find -exec`, and subcommands of any depth
- Copied and filled-in commands keep real braces: `docker inspect -f '{{.Id}}'` no longer comes out as `\{\{.Id\}\}`; examples with nested braces fill in correctly
- Saved commands with a backslash can be deleted, and are saved once
- No more false warnings for names with a dash (`rm my-file`)
- Install never runs a command for another system (apt on a Mac); Homebrew aliases are known (7zip → sevenzip)
- An unknown name opens the search box, an unknown option says so, and man pages are read again after a week
- When a website manual reads from hangs (cheat.sh, for one), pages no longer wait for it each time: it is left alone for 10 minutes
- Two windows open at once no longer mix their pages

## 1.8.0

- Instant: each key updates the results in ~15 ms, down from 130–440 ms. A search index is built once per update; the results are the same, row for row
- A tool's page opens at once, even when its man page has to come from the internet: those rows join the page when they arrive
- The details pane, Enter and Esc are 2–4× faster
- Category rows line up with the tool rows on every system (macOS's awk was off by one column)
- Without perl, everything works as before, from awk

## 1.7.1

- On Linux, every category lists all its tools: shodan, semgrep, tfsec, kubescape and others now show how to install them without Homebrew
- The search box works when Homebrew was installed after manual's last update

## 1.7.0

- Five new categories: post-exploitation, sniffing & spoofing, social engineering, bluetooth/RFID/VoIP, reporting & notes
- 394 hand-picked tools across 26 categories, up from 288; every one has a page
- Every tool in Kali's own tool lists can be found by name, including the contrib and non-free ones (nikto, wpscan, bulk-extractor…)
- Tools no package index has (kerbrute, hayabusa, volatility3, capa, floss, osquery, velociraptor…) show how to install them
- `manual tool <name>` opens a tool whose name is also a manual command, like `last`
- The command map reads every Kali section: 44,598 commands

## 1.6.0

- Tells you when a new version is out: one line at the bottom of the search box, with the command to run
- `manual update` updates manual itself, then the offline data; it shows what changed
- `manual doctor` checks every part manual needs and gives the fix for anything missing
- A clearer `manual --help`, grouped by what you want to do
- On narrow terminals the details move below the list, so nothing gets cut off

## 1.5.0

- A command finds its package: `msfconsole` → metasploit-framework, `searchsploit` → exploitdb, `7z` → 7zip (40,000+ commands)
- Risky commands are flagged: 💀 DANGER for commands that destroy things (running one needs `i am sure`), ⚠ careful for ones that need care
- `manual last` explains the last command you ran
- Ctrl+S saves a command; `manual saved` shows saved and recently used commands
- Tab completion for zsh, bash and fish
- Homebrew: `brew install void0tty/tap/manual`

## 1.4.0

- Colours fit any terminal: dark or light background, 24-bit, 256 or 16 colours, detected
- Output into a file or a pipe has no colour codes

## 1.3.1

- Choices like `{{tcp|udp}}` show a hint, and Enter picks the first one
- `-v1` style flags are explained as an option with a value
- Fewer false attack warnings on blue and white team tools

## 1.3.0

- Every tool of every team: the Kali/Debian package index (72,000+ packages)
- Attack tools are marked, with a legal warning, and only run after you type `authorized`
- Works offline from what it has

## 1.1.0

- Red, blue and white team categories
- Installed or not, and the command that installs it
- Ctrl+Y copies; online man pages; better plain-word search; a new interface

## 1.0.0

- One search box for every command-line tool
