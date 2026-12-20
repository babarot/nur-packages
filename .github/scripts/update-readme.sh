#!/usr/bin/env bash
# Rewrite the Packages table of README.md, between its two markers, from the
# packages themselves: a new package gets a row and a removed one loses it
# without anyone editing the table. Version is the one packaged here, Latest
# a badge of the tool's latest release, so a release that failed to reach
# this repository shows as the two differing. The repository and the Latest badge come
# from the release URL of each package's source, since meta.homepage is not
# always the repository (gomi's is gomi.dev).
set -euo pipefail

cd "$(dirname "$0")/../.."

begin='<!-- packages:begin -->'
end='<!-- packages:end -->'

rows=$(nix eval --json .#packages.x86_64-linux --apply '
  builtins.mapAttrs (_: p: {
    url = builtins.head p.src.urls;
    inherit (p) version;
    command = p.meta.mainProgram;
    description = p.meta.description or "";
  })' | jq -r '
  "| Package | Version | Latest | Command | Description |",
  "|---------|---------|--------|---------|-------------|",
  (to_entries[]
    | (.value.url | capture("^https://github.com/(?<repo>[^/]+/[^/]+)/").repo) as $repo
    | "| [\(.key)](https://github.com/\($repo)) "
      + "| \(.value.version) "
      + "| [![](https://img.shields.io/github/v/release/\($repo)?label=)](https://github.com/\($repo)/releases/latest) "
      + "| `\(.value.command)` "
      + "| \(.value.description | gsub("\\|"; "\\|")) |")')

# ENVIRON, not -v: awk would read the backslashes in rows as escapes
ROWS=$rows awk -v begin="$begin" -v end="$end" '
  $0 == begin { print; print ENVIRON["ROWS"]; skip = 1; next }
  $0 == end { skip = 0 }
  !skip
' README.md >README.md.tmp
mv README.md.tmp README.md
