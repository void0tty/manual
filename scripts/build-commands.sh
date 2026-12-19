#!/usr/bin/env bash
# builds data/commands.tsv.gz: command name → the Kali/Debian package that ships it, for every command whose
# name differs from its package (msfconsole → metasploit-framework, 7z → 7zip, rg → ripgrep).
# sources, strongest first: a file in bin/ or sbin/, a man page in section 1 or 8, a bash completion.
set -euo pipefail
base=${KALI_MIRROR:-https://http.kali.org/kali}/dists/kali-rolling/main
out=${1:-data/commands.tsv.gz}
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
curl -fsSL -A curl/8 "$base/binary-amd64/Packages.gz" | gzip -cd | awk '/^Package: / { print $2 }' > "$tmp/pkgs"
curl -fsSL -A curl/8 "$base/Contents-amd64.gz" | gzip -cd | awk -v P="$tmp/pkgs" '
  BEGIN { while ((getline l < P) > 0) pk[l] = 1
          bad = "(^lib|-dev$|-dbg$|-doc$|-dbgsym$|^python3?-|^golang-|^ruby-|^node-|^rust-|^haskell-|^kali-themes|-l10n|^fonts-)" }
  {
    path = $1; f = ""; pr = 0
    if (path ~ /^(usr\/)?s?bin\/[^\/]+$/) { f = path; sub(/.*\//, "", f); pr = 3 }
    else if (path ~ /^usr\/share\/man\/man[18]\/[^\/]+\.[18](\.gz)?$/) { f = path; sub(/.*\//, "", f); sub(/\.gz$/, "", f); sub(/\.[18]$/, "", f); pr = 2 }
    else if (path ~ /^usr\/share\/bash-completion\/completions\/[^\/_.][^\/]*$/) { f = path; sub(/.*\//, "", f); pr = 1 }
    else next
    if (f !~ /^[A-Za-z0-9][A-Za-z0-9._+-]*$/ || (f in pk)) next      # a package of that very name wins
    n = split($NF, A, ",")
    for (i = 1; i <= n; i++) {
      p = A[i]; sub(/.*\//, "", p)
      if (p == f || p ~ bad) continue
      s = pr * 10 + (index(p, f) || index(f, p) ? 5 : 0)
      if (!(f in best) || s > sc[f] || (s == sc[f] && length(p) < length(best[f]))) { best[f] = p; sc[f] = s }
    }
  }
  END { for (f in best) print f "\t" best[f] }' | LC_ALL=C sort > "$tmp/commands.tsv"
[ "$(wc -l < "$tmp/commands.tsv")" -gt 10000 ] || { echo "too few commands, not writing" >&2; exit 1; }
mkdir -p "$(dirname "$out")"; gzip -9n < "$tmp/commands.tsv" > "$out"
echo "$(wc -l < "$tmp/commands.tsv" | tr -d ' ') commands → $out"
