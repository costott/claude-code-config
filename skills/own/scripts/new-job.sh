#!/usr/bin/env bash
# new-job.sh — Creates the next job folder and prints its id, so every job is named
# JOB-<n> whatever it is about, and two sessions starting jobs at once never share a number.
# The folder is made with mkdir (no -p), which fails when it exists, so the next number is tried on a clash.
#
# Usage:
#   new-job.sh    # creates ~/.claude/my-jobs/JOB-<n> with its tmp/ and prints JOB-<n>
#
# The 100 tries are provisional: more creations at once are not expected. The number is one more than the highest JOB-<n> there, starting at 1. Exits 1 when the folder cannot be created and 2 on arguments.

set -euo pipefail

(( $# == 0 )) || { sed -n 's/^#   //p' "$0" >&2; exit 2; }
root=$HOME/.claude/my-jobs
mkdir -p "$root"

highest=0
for dir in "$root"/JOB-*; do
  number=${dir##*/JOB-}
  [[ $number =~ ^[0-9]+$ ]] && (( 10#$number > highest )) && highest=$(( 10#$number ))
done

for (( number = highest + 1; number <= highest + 100; number++ )); do
  if mkdir "$root/JOB-$number" 2>/dev/null; then
    mkdir "$root/JOB-$number/tmp"
    echo "JOB-$number"
    exit 0
  fi
done
echo "Could not create a job folder under $root" >&2
exit 1
