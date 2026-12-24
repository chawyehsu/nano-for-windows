# GNU nano for Windows

> Windows port of the [GNU nano text editor], made with the conda-forge ecosystem

[![Release](https://github.com/chawyehsu/nano-for-windows/actions/workflows/release.yml/badge.svg)](https://github.com/chawyehsu/nano-for-windows/actions/workflows/release.yml) [![Downloads](https://img.shields.io/github/downloads/chawyehsu/nano-for-windows/total?style=flat&logo=github)](https://github.com/chawyehsu/nano-for-windows/releases) [![Conda Version](https://img.shields.io/conda/vn/chawyehsu/nano.svg)](https://anaconda.org/chawyehsu/nano) [![GitHub Release](https://img.shields.io/github/v/release/chawyehsu/nano-for-windows.svg?logo=github)](https://github.com/chawyehsu/nano-for-windows/releases) ![WinGet Package Version](https://img.shields.io/winget/v/ChawyeHsu.Nano)

## Getting Started

### Features

- Unicode/**UTF-8** support (built against UCRT)
- Syntax highlighting support
- nanorc support and system-wide nanorc discovery
- **Spell checker** and **Formatter** support (only external spell checkers)
- **Full keyboard binding** support
  1. For `M-X` rebindings, full support for all characters in
     the ASCII range is now available. This means you can configure
     and use key combinations such as `M-<`, `M-=`, `M-@`, etc.,
     with more consistent key bindings with the nano on Unix.
  2. For `M-X` rebindings, only the left `Alt` key is now captured.
     This means you can still type less frequently used characters
     using the right `Alt` as `AltGr` key even if you have configured
     many key combos of `Alt`. This is especially crucial for users
     with keyboard layouts such as US International and German.
  3. Most key combinations related to `Backspace`, `Del`, and the
     arrow keys now behave consistently with the nano on Unix.
- `positionlog` support (Saved anchors restored when file is reopened, v8.5+)
- Copy/paste support
- Mouse support

### Install

#### Winget

```console
winget install chawyehsu.nano
```

#### Conda

Pre-built artifacts of **nano-for-windows** are available on chawyehsu's conda
channel. You can install it with [pixi] or conda/mamba.

```shell
pixi global install nano -c chawyehsu -c conda-forge
```

#### Scoop

Or you can install it with [Scoop](https://scoop.sh/):

```plain
scoop bucket add dorado https://github.com/chawyehsu/dorado
scoop install dorado/nano
```

#### Manual

Or you may download the pre-built artifact from [GitHub Releases], extract the
files to a directory and add the `bin` directory to your `PATH` environment variable.

Then run `nano --version` to verify the installation.

## Development

Prerequisites: PowerShell, Git, [pixi], [Jujutsu]

```shell
jj git clone https://github.com/chawyehsu/nano-for-windows
cd nano-for-windows
pixi install
pixi run setup
# First build
pixi run build
# Make new patches to the source code, then rebuild
pixi run rebuild
# Collect and update patches
# jj describe "win32: ..."
# git format-patch [--start-number M] -N HEAD
# mv *.patch patches/latest/
```

### Renewing Patches with Coding Agents

Patches live in `patches/` and are grouped by GNU nano version. When a new
upstream release breaks them, `check-upstream.yml` opens a release-tracking issue
with a link to the upstream diff. Renewing can be assisted by the
[`renew-patches` skill](.agents/skills/renew-patches/SKILL.md), which is driven
from an agent session rather than a script alone.

Start from a clean working copy (`jj status`) with `gh`, `pixi` and `jj` available:

```shell
pixi install
```

Then ask the agent to renew the patches for the pending release, e.g.
**_"Renew the patches using the renew-patches skill."_** It will:

1. Read the open `upstream-release` issue and derive the old and new versions.
2. Stop if `patches/<old-version>/` already exists, meaning that release was
   already snapshotted.
3. Snapshot `patches/latest/` verbatim into `patches/<old-version>/`.
4. Fetch the upstream diff and slice it per patch.
5. Repair each patch until a clean apply and build pass.

Verification can be run independently at any time, in a throwaway `jj`
workspace that never touches the current working copy:

```shell
# A frozen patch set
pwsh -nop .agents/skills/renew-patches/scripts/verify-patches.ps1 -Version 9.2
# The working set, built against a release
pwsh -nop .agents/skills/renew-patches/scripts/verify-patches.ps1 -Version 9.3 -WorkingSet
```

Renewals are atomic and never invent patches: the tool never adds a patch file
and never renumbers filenames, and it proposes deletions for you to decide
rather than performing them. A renewal that cannot reach a green build restores
the working set and reports what blocked it. Review the result with `jj diff`,
edits are left uncommitted on purpose, and a report is written to
`.cache/renew-<version>/report.md`.

## Knowledge

GNU nano has been ported to Windows by different developers at different times.
However, existing ports are either no longer maintained or rarely updated, or
they contain problems that the porters were unwilling to address. Therefore, I
decided to port and maintain my own edition.

### Build Pipeline

The pre-built artifacts provided in this repository are built with the conda-forge
ecosystem, and then reuploaded to GitHub Releases. The recipe is available on the
repo [chawyehsu/conda-recipes], build logs are also available there.

### Prior work

- [Official build for Windows]
- [lhmouse/nano-win]
- [okibcn/nano-for-windows] (_[what's the difference]_)

## License

**nano-for-windows** © [Chawye Hsu](https://github.com/chawyehsu). Released under the [GPL-3.0-or-later](LICENSE) license.

> [Blog](https://chawyehsu.com) · GitHub [@chawyehsu](https://github.com/chawyehsu) · Twitter [@chawyehsu](https://twitter.com/chawyehsu)

[GNU nano text editor]: https://www.nano-editor.org
[GitHub Releases]: https://github.com/chawyehsu/nano-for-windows/releases
[pixi]: https://pixi.sh
[Jujutsu]: https://www.jj-vcs.dev/
[chawyehsu/conda-recipes]: https://github.com/chawyehsu/conda-recipes/tree/main/nano
[Official build for Windows]: https://www.nano-editor.org/dist/win32-support/
[lhmouse/nano-win]: https://github.com/lhmouse/nano-win
[okibcn/nano-for-windows]: https://github.com/okibcn/nano-for-windows
[what's the difference]: https://github.com/okibcn/nano-for-windows/issues/40#issuecomment-4343354155
