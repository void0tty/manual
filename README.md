# manual

**One search box for every command-line tool.** Type a tool name or a plain question.
`manual` shows real examples, explains every part of a command, and fills a command in with you.

![manual: search in plain words, fill in an example, save it, and see what a risky command does](docs/demo.gif)

```
curl -fsSL https://raw.githubusercontent.com/void0tty/manual/main/install.sh | sh
```

or with Homebrew:

```
brew install void0tty/tap/manual
```

Works on macOS, Linux (Ubuntu, Debian, Kali, Fedora, Arch…), WSL and BSD, in any terminal.

---

## What it does

**Every tool, any team.** The offline index has 7,500+ tldr pages (33,000 examples), every package
in the Kali/Debian archive, contrib and non-free included (73,000+), every Homebrew formula and app (~16,000), and every command
already on your machine. Each tool has a description, homepage and install command. A tool that
isn't indexed is still looked up live (Homebrew, cheat.sh, Arch/Debian man pages).

**Ask in plain words.** You don't need to know the tool's name.

```
manual › how to compress a folder
  zip        › Add files/directories to a specific archive
manual › find hidden directories on a website
  gobuster     Brute-forces hidden paths on web servers and more.
manual › read file metadata
  exiftool     Read and write meta information in files.
```

**Every part of a command, explained.** The explanations come from man pages: yours, or fetched
from Arch Linux or Debian when the tool isn't installed yet.

```
$ manual explain tar -xzvf backup.tar.gz -C ~/out
  tar                      Archiving utility.
  -xzvf                    short options joined together:
    -x                     Extract to disk from the archive. …
    -z                     Compress the resulting archive with gzip(1). …
    -v                     Produce verbose output. …
    -f                     Read the archive from or write the archive to the specified file. …
  backup.tar.gz            argument
  -C                       … change directories after opening the archive but before extracting …
```

**Risky commands are flagged.** Commands that destroy things get a red `💀 DANGER` line: wiping a
disk with `dd` or `mkfs`, `rm -rf /` or your home folder, a fork bomb, `chmod -R` on the whole system.
Running one of them from `manual` also needs you to type `i am sure`. Commands that need care get a
yellow `⚠ careful` line: `rm -rf`, `git reset --hard`, `git push --force`, `curl … | sh`.

```
$ manual explain rm -rf build
  ⚠ careful deletes files and whole folders for good, without asking (they do not go to the Trash)
```

**Explain the command you just ran.** `manual last` explains the last command in your shell history,
for when you pasted something from a tutorial and want to know what it did.

It also explains pipes, redirects and `sudo` (`manual explain 'ps aux | grep node > out.txt'`) and
subcommands (`manual explain git commit --amend`).

**Fill in an example, then run it.** Pick an example and type your own values into the blue parts.
Tab completes file names. `manual` explains the finished command, copies it to the clipboard, and
asks whether to run it now.

**Browse by team.** 26 categories, 390+ hand-picked tools:
- **Red team:** recon & OSINT, web attacks, passwords & hashes, exploits, Windows & Active Directory,
  wireless, shells & pivoting, post-exploitation, sniffing & spoofing, social engineering,
  bluetooth, RFID & VoIP
- **Blue team:** network monitoring, logs & detection, incident response, forensics, malware analysis
- **White team:** audit & compliance, hardening & firewalls, vulnerability & code scanning,
  encryption & secrets, reporting & notes
- **Everyday:** files, text, system, network, development

Each category shows how many of its tools you already have. Every tool in Kali's own tool lists can be
found by name, and well-known tools that no package index has (kerbrute, hayabusa, volatility3, capa,
osquery…) come with their install command.

**Attack tools are marked.** A red `⚠` marks red team tools and any package whose description shows
it is an attack tool. Their pages say *only use it on systems you own or have written permission to
test*. Before `manual` runs one of their commands, you have to type `authorized`.

**See at a glance what you have.** `●` installed, `○` not installed. A missing tool shows the exact
command that installs it (brew, apt, dnf, pacman, apk), and installing always asks first. A command
named unlike its package still finds it: `msfconsole` → `metasploit-framework`, `searchsploit` →
`exploitdb`, `7z` → `7zip` (44,000+ commands, mapped from the Kali/Debian archive).

**Never stuck on an old example.** Examples come from tldr and can be older than your version. An installed
tool has a "help of your version" row that shows its own `--help`, and a command whose program is missing
is never run: you get the way to install it instead.

**Quick copy.** **Ctrl+Y** copies whatever is highlighted: an example command, or an install command.

**Your own cheatsheet.** **Ctrl+S** saves the highlighted command. `manual saved` lists what you saved
and the commands you filled in lately: Enter uses one again, Ctrl+D deletes it.

**Tab completion** for zsh, bash and fish: `manual ta<Tab>` → `tar`, `tail`, `tac`. The installer
sets it up; or add `manual completion zsh` (or `bash`, `fish`) to your shell yourself.

**Each tool's page has** simple examples, more examples (cheat.sh), every option A–Z (man page),
its website, and an install command when the tool is missing.

**Instant, and fine offline.** The data downloads once (~25 MB, ~75 MB on disk with its search
index). Each key you type updates the results in about 15 ms, and a tool's page opens at once:
anything that has to come from the internet joins the page when it arrives. Online lookups are cached for 7 days. When you're offline, `manual` keeps
working from what it has and retries the online sources when you're back.

## Use

| | |
|---|---|
| `manual` | the search box |
| `manual tar` · `manual git commit` | a tool's page |
| `manual how rename many files` | the search box, opened with a question |
| `manual explain <command>` | what every part of a command does |
| `manual last` | explain the last command you ran |
| `manual saved` | your saved commands, and the ones you used lately |
| `manual completion zsh\|bash\|fish` | print the tab-completion script |
| `manual update` | the newest manual, and fresh offline data |
| `manual doctor` | check every part, with the fix for anything missing |
| `manual --help` | all of the above |

In the box: **Enter** opens · **Ctrl+Y** copies · **Ctrl+S** saves · **Esc** goes back.

## Staying up to date

When a new version is out, a line at the bottom of the search box says so, with the command to run:

```
↑ 1.7.0 available · run: manual update
```

`manual update` replaces manual with the newest version, shows what changed, and refreshes the
offline data. With Homebrew the line says `brew upgrade manual` instead. manual looks for a new
version at most once a day, in the background, so it never slows anything down. Every change is in
[CHANGELOG.md](CHANGELOG.md).

## Settings

Put these in your `~/.zshrc` or `~/.bashrc`. You rarely need them: manual detects what fits.

| | |
|---|---|
| `MANUAL_THEME=dark` or `light` | colours for your terminal's background |
| `MANUAL_COLORS=truecolor`, `256`, `16` or `none` | how many colours to use |
| `MANUAL_NO_UPDATE_CHECK=1` | never look for a new version |
| `NO_COLOR=1` | no colours at all |

If something does not work, `manual doctor` shows which part is missing and how to fix it.

## Any terminal, any theme

`manual` picks its colours to fit the terminal it runs in. On a light background it switches to a
dark-on-light palette, so nothing turns invisible. Modern terminals get the exact palette; older
ones (macOS Terminal, PuTTY, tmux/screen, the Linux console) get the nearest colours they can show.
Output into a file or a pipe has no colour codes. On a narrow terminal the details move below the list.

## Requirements

`bash`, `curl`, `unzip`, `gzip`, `awk`, `tar` (already on almost every system). `man` is needed for
explanations. `perl` (also on almost every system) makes the search instant; without it the same
results come from `awk`, more slowly. The search box uses `fzf` 0.65+: if yours is missing or older, `manual` downloads its
own copy into `~/.local/share/manual/bin`.

## Uninstall

```
rm ~/.local/bin/manual && rm -rf ~/.local/share/manual ~/.cache/manual
```

Then delete the lines under `# manual` in your `~/.zshrc` or `~/.bashrc`. With Homebrew: `brew uninstall manual`.

## Credits

Examples: [tldr-pages](https://github.com/tldr-pages/tldr) (CC BY 4.0) and [cheat.sh](https://cheat.sh).
Tool info: the [Kali](https://www.kali.org) package index and [Homebrew](https://formulae.brew.sh).
Man pages: your system, [Arch Linux](https://man.archlinux.org) and [Debian](https://manpages.debian.org).
Search box: [fzf](https://github.com/junegunn/fzf).

MIT License.
