# manual

**One search box for every command-line tool.** Type a tool name or a plain question.
`manual` shows real examples, explains every part of a command, and fills a command in with you.

```
curl -fsSL https://raw.githubusercontent.com/void0tty/manual/main/install.sh | sh
```

Works on macOS, Linux (Ubuntu, Debian, Kali, Fedora, Arch…), WSL and BSD, in any terminal.

---

## What it does

**Ask in plain words.** You don't need to know the tool's name.

```
manual › how to compress a folder
  zip        › Add files/directories to a specific archive
  tar        › Create a gzipped archive and write it to a file
manual › find large files
  find       › Find files matching a given size range
```

**Every part of a command, explained.** This comes from the real man pages on your machine:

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

It also reads pipes, redirects and `sudo`: `manual explain 'ps aux | grep node > out.txt'`.
Subcommands work too: `manual explain git commit --amend`.

**Fill in an example, then run it.** Pick an example and type your own values into the blue parts.
Tab completes file names. The finished command is explained and copied to the clipboard, and
`manual` asks whether to run it now.

**Red, blue and white team, plus everyday work.** Open the box and browse by category:
recon & OSINT, web attacks, passwords & hashes, exploits, Windows & Active Directory, wireless,
shells & pivoting · network monitoring, logs & detection, forensics, malware analysis · audit &
hardening · files, text, system, network, development. Each category shows how many of its
tools you already have.

```
manual › crack password hash
▸ red team · passwords & hashes   9 tools, 0 installed
› john       Crack password hashes
› hashcat    …
manual › find hidden directories on a website
○ gobuster   Brute-forces hidden paths on web servers
```

**See at a glance what you have.** `●` installed, `○` not installed. A missing tool shows the exact
command that installs it on your system (brew, apt, dnf, pacman, apk), and **Ctrl+Y** copies it.

**Quick copy.** **Ctrl+Y** copies whatever is highlighted: an example command, or an install command.

**Every option, A–Z, even before you install.** If there's no man page on your machine, it is
fetched from Arch Linux or Debian, so `explain` and the full reference work for tools you don't
have yet.

**Every tool.** That covers 7,500+ offline pages (33,000 examples, all platforms), every Homebrew formula and app (~16,000), and
every command already on your machine. Installed tools show a green dot. A tool you don't have
yet shows its install command.

**Each tool's page has:**
- simple examples
- more examples (from cheat.sh)
- every option, A–Z (from the man page)
- its website
- an install command, when the tool is missing

**Fast and offline.** The pages download once (~3.5 MB) and searching is instant. Online sources
are cached for 7 days.

## Use

| | |
|---|---|
| `manual` | the search box |
| `manual tar` · `manual git commit` | a tool's page |
| `manual how rename many files` | open the box with a question |
| `manual explain <command>` | what every part does |
| `manual update` | refresh the offline pages |

In the box: **Enter** opens · **Ctrl+Y** copies · **Esc** goes back.

## Requirements

`bash`, `curl`, `unzip`, `awk`, `tar` (already on almost every system). `man` is needed for
explanations. `fzf` 0.65+ is used for the search box: if yours is missing or older, `manual`
downloads its own copy into `~/.local/share/manual/bin`.

## Uninstall

```
rm ~/.local/bin/manual && rm -rf ~/.local/share/manual ~/.cache/manual
```

## Credits

Examples: [tldr-pages](https://github.com/tldr-pages/tldr) (CC BY 4.0) and [cheat.sh](https://cheat.sh).
Tool info: [Homebrew](https://formulae.brew.sh). Search box: [fzf](https://github.com/junegunn/fzf).
Explanations: your system's man pages.

MIT License.
