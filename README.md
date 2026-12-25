# nur-packages

Nix packages for [babarot](https://github.com/babarot)'s tools.

[![Check](https://github.com/babarot/nur-packages/actions/workflows/check.yaml/badge.svg)](https://github.com/babarot/nur-packages/actions/workflows/check.yaml)

## Usage

```sh
nix run github:babarot/nur-packages#naminator
```

As a flake input:

```nix
inputs.babarot.url = "github:babarot/nur-packages";
# ...
home.packages = [ inputs.babarot.packages.${pkgs.stdenv.hostPlatform.system}.naminator ];
```

## Packages

Every package installs the prebuilt binary of a release. Nothing here is built from source. Each `pkgs/<name>/default.nix` is generated when the tool is released and pushed here by a bot, so do not edit it by hand: change the tool's release configuration instead.

<!-- packages:begin -->
| Package | Version | Latest | Command | Description |
|---------|---------|--------|---------|-------------|
| [c-c-statusline](https://github.com/babarot/c-c-statusline) | 0.5.1 | [![](https://img.shields.io/github/v/release/babarot/c-c-statusline?label=)](https://github.com/babarot/c-c-statusline/releases/latest) | `c-c-statusline` | A Deno-powered status line for Claude Code CLI |
| [cf-infra](https://github.com/babarot/cf-infra) | 0.1.0 | [![](https://img.shields.io/github/v/release/babarot/cf-infra?label=)](https://github.com/babarot/cf-infra/releases/latest) | `cf-infra` | Declarative Cloudflare infrastructure management via YAML |
| [changed-objects](https://github.com/babarot/changed-objects) | 0.4.0 | [![](https://img.shields.io/github/v/release/babarot/changed-objects?label=)](https://github.com/babarot/changed-objects/releases/latest) | `changed-objects` | Get changed objects in Git commit |
| [claude-recall](https://github.com/babarot/claude-recall) | 1.16.1 | [![](https://img.shields.io/github/v/release/babarot/claude-recall?label=)](https://github.com/babarot/claude-recall/releases/latest) | `recall` | Archive and search coding agent sessions |
| [enter](https://github.com/babarot/enter) | 0.6.0 | [![](https://img.shields.io/github/v/release/babarot/enter?label=)](https://github.com/babarot/enter/releases/latest) | `enter` | Show contextual info when you press Enter on an empty prompt |
| [gh-desk](https://github.com/babarot/gh-desk) | 0.23.0 | [![](https://img.shields.io/github/v/release/babarot/gh-desk?label=)](https://github.com/babarot/gh-desk/releases/latest) | `gh-desk` | A desk in your terminal for the pull requests waiting on you |
| [gh-infra](https://github.com/babarot/gh-infra) | 0.26.0 | [![](https://img.shields.io/github/v/release/babarot/gh-infra?label=)](https://github.com/babarot/gh-infra/releases/latest) | `gh-infra` | A gh extension for infrastructure management |
| [gh-mini](https://github.com/babarot/gh-mini) | 0.6.1 | [![](https://img.shields.io/github/v/release/babarot/gh-mini?label=)](https://github.com/babarot/gh-mini/releases/latest) | `gh-mini` | A small, local GitHub for a directory of Markdown |
| [gist](https://github.com/babarot/gist) | 2.2.0 | [![](https://img.shields.io/github/v/release/babarot/gist?label=)](https://github.com/babarot/gist/releases/latest) | `gist` | Read and edit your GitHub Gists from the terminal |
| [gomi](https://github.com/babarot/gomi) | 1.14.2 | [![](https://img.shields.io/github/v/release/babarot/gomi?label=)](https://github.com/babarot/gomi/releases/latest) | `gomi` | A Safer Alternative to the UNIX rm Command! |
| [naminator](https://github.com/babarot/naminator) | 0.3.1 | [![](https://img.shields.io/github/v/release/babarot/naminator?label=)](https://github.com/babarot/naminator/releases/latest) | `naminator` | Bulk-rename w/ EXIF metadata |
| [regomark](https://github.com/babarot/regomark) | 0.7.0 | [![](https://img.shields.io/github/v/release/babarot/regomark?label=)](https://github.com/babarot/regomark/releases/latest) | `regomark` | Check Markdown documents with rego policies |
| [rexiew](https://github.com/babarot/rexiew) | 0.2.0 | [![](https://img.shields.io/github/v/release/babarot/rexiew?label=)](https://github.com/babarot/rexiew/releases/latest) | `rexiew` | Review your coding agent's diff in Rex, and send your comments back to it |
| [syno](https://github.com/babarot/syno) | 0.7.0 | [![](https://img.shields.io/github/v/release/babarot/syno?label=)](https://github.com/babarot/syno/releases/latest) | `syno` | Understand your Synology NAS with a CLI for people and an MCP server for AI agents |
| [tfx](https://github.com/babarot/tfx) | 0.1.0 | [![](https://img.shields.io/github/v/release/babarot/tfx?label=)](https://github.com/babarot/tfx/releases/latest) | `tfx` | A two-pane file manager for the terminal |
| [xxsv](https://github.com/babarot/xxsv) | 0.3.0 | [![](https://img.shields.io/github/v/release/babarot/xxsv?label=)](https://github.com/babarot/xxsv/releases/latest) | `xxsv` | Show a CSV, TSV, LTSV or JSONL file as a table in the browser, kept up to date as you edit it |
| [zhist](https://github.com/babarot/zsh-history) | 0.6.0 | [![](https://img.shields.io/github/v/release/babarot/zsh-history?label=)](https://github.com/babarot/zsh-history/releases/latest) | `zhist` | Search your zsh history in place, by directory and by repository |
<!-- packages:end -->

The table is written by the [README](.github/workflows/readme.yaml) workflow whenever a push changes `pkgs/`, so do not edit it by hand. Version is the version packaged here and Latest the tool's latest GitHub release; they differ when a release failed to push its package.

c-c-statusline's derivation is written by [the tool's release workflow](#the-tools-release-workflow); every other one by [GoReleaser](#goreleaser). claude-recall also installs its Claude Code plugin under `share/claude-plugin/claude-recall`.

### GoReleaser

The tool's `.goreleaser.yaml` has a [`nix` section](https://goreleaser.com/customization/nix/) pointing at this repository. On each release GoReleaser writes the derivation from the release archives and commits it as goreleaserbot. The derivation unpacks the archive and copies the binary; Nix's usual fixup runs on it, which changes nothing in a statically linked Go binary.

### The tool's release workflow

c-c-statusline is a Deno program, and `deno compile` keeps the program at the end of the executable. Nix's fixup patches the interpreter and rpath of a dynamically linked Linux binary and appends the new paths to the file, which breaks it. GoReleaser's derivation cannot turn fixup off, so the release workflow of c-c-statusline writes its own derivation with `dontFixup = true` (`.github/scripts/nix-derivation.sh` there) and commits it as github-actions[bot].

The binary expects the system's dynamic loader (`/lib/ld-linux-*.so`), so on NixOS it does not run as it is.

## Check

The [Check](.github/workflows/check.yaml) workflow builds every package and runs it with `--version` on each push to main, including the bots' pushes, and on pull requests. It runs on x86_64-linux, aarch64-linux and aarch64-darwin; x86_64-darwin has no hosted runner left. A package that fails to build or to run fails the check. Output that does not mention the packaged version is a warning only.

Run it locally for the current system with:

```sh
.github/scripts/check-packages.sh
```

## Adding a tool

- A Go tool: add a `nix` section to its `.goreleaser.yaml`. See [babarot/naminator](https://github.com/babarot/naminator) for an example. GoReleaser needs a token that can push here, and `nix-hash` on the release runner.
- Anything GoReleaser cannot package: generate the derivation in the tool's release workflow, as [babarot/c-c-statusline](https://github.com/babarot/c-c-statusline) does.

Either way, the command must print its version and exit 0 when run with `--version`, since the [Check](#check) runs it so; a `version` subcommand alone fails it.

Any directory under `pkgs/` is picked up by `default.nix` and the flake, so nothing else needs to change here.

## Removing a tool

Delete `pkgs/<name>`, and remove the `nix` section (or the workflow step) from the tool's release configuration. Otherwise its next release adds the package back.
