#!/usr/bin/env bash
#
# Sign and hash every report in this repository.
#
# Produces, at the repository root:
#
#   <module>/<report>.pdf.asc   detached armoured signature, one per report
#   SHA256SUMS                  sha256 of every report, by basename
#   SHA256SUMS.asc              detached signature over SHA256SUMS
#
# Both models on purpose. The per-file signature is what someone who
# grabbed one report out of one module directory wants; the signed
# manifest is what someone cloning or mirroring the lot wants, and it is
# the only artefact that has to be regenerated when a report is added.
# A bare SHA256SUMS proves nothing — whoever can replace a PDF can
# replace the line about it — so the signature over it carries the
# weight.
#
# Usage:
#   script/sign-reports.sh                    # sign with the portfolio key
#   KEY=<other-key-id> script/sign-reports.sh
#
# Re-run after adding, replacing or regenerating any report. Never edit
# SHA256SUMS by hand: it is derived, and a hand-edited manifest whose
# signature still verifies is worse than no manifest at all.

set -euo pipefail

# The portfolio key. Same key the site signs its downloads with.
KEY="${KEY:-BFB092454FAFECB4}"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

# Globbed rather than listed. Unlike a website's public directory, this
# repository holds nothing but published coursework — every PDF in a
# module directory is a report that should be signed, and a new module
# should not need this script edited to be covered.
# Two kinds of published artefact, collected separately and signed together:
# the module reports, one directory deep, and the rebuilt presentations. Both
# are things a reader downloads and might want to verify, so both belong in the
# manifest — a deck that plays offline from a USB stick has exactly the same
# tampering problem as a PDF.
reports=()
while IFS= read -r f; do
  reports+=("${f#./}")
done < <(
  {
    find . -mindepth 2 -maxdepth 2 -type f -name '*.pdf' -not -path './.git/*'
    find ./presentations -maxdepth 1 -type f -name '*.html'
  } 2>/dev/null | sort
)

if [[ ${#reports[@]} -eq 0 ]]; then
  echo "no reports or presentations found under $ROOT — nothing to sign" >&2
  exit 1
fi

# The manifest stores BASENAMES, not the paths the reports sit at here.
#
# Anyone who downloads a PDF from the web UI gets it flat — it lands in
# ~/Downloads with no module directory around it. A manifest line saying
# `CMP209-Digital-Forensics/CMP209-...pdf` therefore matches nothing they
# hold, and `shasum -c --ignore-missing` silently skips every file it
# cannot find at that path: a check that reports success while verifying
# nothing. Basenames are what the reader actually has.
#
# That only holds while basenames are unique, so abort rather than emit a
# manifest with two different reports under one name.
dupes=$(for f in "${reports[@]}"; do basename "$f"; done | sort | uniq -d)
if [[ -n "$dupes" ]]; then
  echo "aborting — duplicate basenames would collide in the manifest:" >&2
  echo "$dupes" >&2
  exit 1
fi

echo "signing ${#reports[@]} reports and presentations with $KEY"

for f in "${reports[@]}"; do
  # --yes so a re-run replaces a stale signature rather than stopping to
  # ask. The signature is derived from the file, so there is nothing in
  # the old one worth keeping once the file has moved on.
  gpg --local-user "$KEY" --armor --yes --detach-sign --output "$f.asc" "$f"
  # Verify immediately. gpg exits 0 on a signature it then cannot verify
  # against the file, and a BAD signature that reaches a reader is
  # indistinguishable from a tampered download — so the check belongs
  # one line after the signature is made, not in whatever anyone
  # remembers to run later.
  gpg --verify "$f.asc" "$f" >/dev/null 2>&1 || {
    echo "  FAILED  $f — signature does not verify" >&2
    exit 1
  }
  echo "  signed  $f"
done

# shasum over sha256sum: present on macOS and Linux alike, and it emits
# the format `sha256sum -c` reads. Run from each report's own directory
# so the path it prints is the bare name.
: > SHA256SUMS
for f in "${reports[@]}"; do
  ( cd "$(dirname "$f")" && shasum -a 256 "$(basename "$f")" ) >> SHA256SUMS
done
echo "  hashed  ${#reports[@]} files"

gpg --local-user "$KEY" --armor --yes --detach-sign \
  --output SHA256SUMS.asc SHA256SUMS
echo "  signed  SHA256SUMS"

# Verify what was just written, by resolving each basename back to its
# real path. `shasum -c` run from the root cannot find a file that lives
# in a module directory and reports "FAILED open or read" for every line
# — which looks like a broken manifest and is not: it is the basename
# format doing its job for a reader who downloaded the reports flat.
echo
echo "verifying what was just written:"
gpg --verify SHA256SUMS.asc SHA256SUMS >/dev/null 2>&1 \
  || { echo "  MANIFEST SIGNATURE FAILED" >&2; exit 1; }

fail=0
missing=0
while read -r want name; do
  [[ -n "$name" ]] || continue
  path=$(find . -name "$name" -type f -not -path './.git/*' -print -quit 2>/dev/null)
  if [[ -z "$path" ]]; then
    echo "  missing  $name" >&2
    missing=1
    continue
  fi
  got=$(shasum -a 256 "$path" | cut -d' ' -f1)
  [[ "$want" == "$got" ]] || { echo "  MISMATCH  $name" >&2; fail=1; }
done < SHA256SUMS

[[ $fail -eq 0 && $missing -eq 0 ]] || exit 1
echo "  signature and every hash verified (${#reports[@]} files)"
