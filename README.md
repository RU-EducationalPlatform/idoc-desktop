<div align="center">

<img src="docs/mark.png" width="88" alt="">

# IDoc

**One file holds the whole lesson — and an app that runs all of it on your own computer.**

Prose, mathematics, slide decks, circuits, runnable code and autograded
questions, written in plain text and rendered live as you type.

[![Latest release](https://img.shields.io/github/v/release/RU-EducationalPlatform/idoc-desktop?style=for-the-badge&label=latest&color=584bb0)](../../releases/latest)
[![macOS](https://img.shields.io/badge/macOS-Apple%20silicon-1f1d2e?style=for-the-badge)](../../releases/latest)
[![Windows](https://img.shields.io/badge/Windows-10%20%2F%2011-1f1d2e?style=for-the-badge)](../../releases/latest)
[![Linux](https://img.shields.io/badge/Linux-x86__64-1f1d2e?style=for-the-badge)](../../releases/latest)
[![Downloads](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FRU-EducationalPlatform%2Fidoc-desktop%2Fmain%2Fstats%2Fdownloads.json&cb=2&style=for-the-badge)](#downloads)

[Download](#download) · [What it does offline](#what-the-app-does-that-a-browser-cannot) · [First run](#first-run) · [Add-ons](#add-ons) · [Updates](#updates) · [Write IDoc anywhere](#write-idoc-anywhere)

</div>

<br>

<img src="docs/editor.png" alt="The IDoc editor: the source of a quiz on the left, the rendered paper with typeset mathematics and live question widgets on the right.">

<div align="center"><sub>The source on the left, the paper on the right, both live. Same document, same answers, same marking as the web.</sub></div>

<br>

This is where the **installed app** is published: the downloads, the add-on
packs, and the feed the app checks for updates.

---

## Download

Take the newest build from **[Releases](../../releases/latest)**.

| Your computer | The file to take | About |
|---|---|---|
| **macOS**, Apple silicon | `IDoc-<version>-arm64.dmg` | ~363 MB · drag to Applications |
| **Windows** 10 / 11, 64-bit | `IDoc-Setup-<version>.exe` | ~309 MB · installs for you alone, no administrator needed |
| **Linux**, 64-bit | `IDoc-<version>-x86_64.AppImage` | ~353 MB · one file, no install — [see below](#opening-it-on-linux) |

> [!IMPORTANT]
> **These builds are not signed yet.** macOS will say the app is from an
> unidentified developer — open it once with right-click → **Open**. Windows
> SmartScreen will warn — **More info** → **Run anyway**. Signing identities are
> being arranged; until they exist, this notice is the honest state of it.

<!-- stats:start -->
### Downloads

| Platform | v1.1.6 | All releases |
|---|---:|---:|
| macOS | 0 | 13 |
| Windows | 0 | 22 |
| Linux | 0 | 7 |
| Early testers | | 10 |
| **Total** | **0** | **52** |

<img src="stats/releases.svg" alt="Installer downloads per release, last 12 releases" width="640">

<sub>Counted from GitHub's own release counters: the installers only, not add-on packs or tools. The early testers are counted once, as a group; after that only real downloads count, each release from the moment we finished checking it (counting began 2026-11-21). A count is a download, not a person.</sub>
<!-- stats:end -->

### Opening it on Linux

An AppImage is the whole app in one file: nothing to install, nothing to
uninstall — keep it wherever you like and delete it when you are done. Two
steps, and a third only if your machine needs it.

**1. Let it run.** A downloaded file is not executable. In Files, right-click →
**Properties** → **Permissions** → tick **Allow executing file as program**; or
in a terminal:

```bash
chmod +x IDoc-*-x86_64.AppImage
```

Skip this step and the only thing you get is `Permission denied`.

**2. Open it.** Double-click it, or run `./IDoc-*-x86_64.AppImage`.

**3. Only if it refuses, naming `fusermount`:**

```
fuse: failed to exec fusermount: No such file or directory
open dir error: No such file or directory
```

Nothing is wrong with the app or the download. An AppImage mounts itself using
FUSE, and many machines no longer ship it. Either run it without mounting —

```bash
./IDoc-*-x86_64.AppImage --appimage-extract-and-run
```

— or install FUSE once, after which double-clicking works: `sudo apt install
fuse` on Debian, `libfuse2` on Ubuntu 22.04, `libfuse2t64` on Ubuntu 24.04,
`sudo dnf install fuse` on Fedora.

A good place to keep the file is `~/Applications`, so an update is one file
replaced.

---

## What the app does that a browser cannot

**Everything works offline.**
The editor, PDF typesetting, Python, C and C++, the circuit simulator,
read-aloud and voice commands all run on your own machine. Nothing is sent
anywhere to make a document work.

**Your work is yours.**
Documents are files in a folder you choose. Answers typed into a paper survive
a crash or a lost connection, and are handed in when the connection returns.

**Locked exams that are not spyware.**
A course can set a paper that is taken only in the app's locked window. It
takes no pictures and watches no screens. It puts the paper in a window you
cannot leave without the attempt recording that you did — and it says exactly
that on screen before you start.

**The course still comes from the server.**
Signing in, the class list, marks and hand-ins are the same as on the web. The
app signs in through your own browser, never a window of its own, and you can
sign a computer out again from your profile at any time.

---

## First run

One screen, seven short steps, and every answer can be changed later.

<table>
<tr>
<td width="50%"><img src="docs/setup-welcome.png" alt="The welcome step, listing the fonts and libraries included with IDoc."></td>
<td width="50%"><img src="docs/setup-who.png" alt="Choosing whether you write and teach, are a student, or are working offline alone."></td>
</tr>
<tr>
<td><sub><b>Welcome.</b> What ships inside, and under which licence.</sub></td>
<td><sub><b>Who it is for.</b> A student is never asked to lay out folders.</sub></td>
</tr>
<tr>
<td><img src="docs/setup-server.png" alt="Choosing a server; the app has checked that it is reachable and reports how sign-in will work."></td>
<td><img src="docs/setup-addons.png" alt="The add-ons step, listing narrators, speech to text, read-aloud voices and Arduino sketch building with their sizes."></td>
</tr>
<tr>
<td><sub><b>Your server.</b> Checked for real, before you continue.</sub></td>
<td><sub><b>Add-ons.</b> Tick what you need; skip them all and IDoc still works.</sub></td>
</tr>
</table>

IT staff can skip the window entirely: `IDoc --setup-apply choices.json` applies
the same answers headlessly and exits non-zero, with a reason, if any of them
is wrong.

---

## Add-ons

The app installs small and offers the heavy parts when you need them. Open the
**IDoc menu → Add-ons**, or tick them during setup. Each is downloaded from this
repository, checked against a fingerprint, and refused outright if it does not
match — a pack that fails the check writes nothing.

| Add-on | What it gives you | macOS | Windows | Linux |
|---|---|:--:|:--:|:--:|
| **Read-aloud voices** | The Piper voices behind `@say`, with espeak-ng | 747 MB | 747 MB | 747 MB |
| **Every Python package** | The full library set for `@code(python)` | 384 MB | 384 MB | 384 MB |
| **Narrators and your own voice** | Read-aloud and voice cloning on this computer | 261 MB | — | 134 MB |
| **Speech to text** | Voice commands and transcription, with whisper.cpp | 137 MB | 134 MB | 138 MB |
| **C and C++** | A toolchain for `@code(c)` without one installed | — | 74 MB | 74 MB |
| **Arduino sketches** | Builds `@EECad(sourdough)` sketches with avr-gcc 7.3.0 | 53 MB | 50 MB | 53 MB |

Removing one takes it off the computer again; nothing is left behind.

<details>
<summary><b>Where the packs actually live</b></summary>

<br>

The archives are published on their own tag, **[`packs-v1`](../../releases/tag/packs-v1)**,
so an app release lists the three things a person downloads rather than fifteen
things a machine does. That tag is marked a pre-release on purpose: GitHub's
"latest" is the newest release that is *not* one, and the app finds its update
feed through `releases/latest`.

`manifest.json` on the app's own release is the list the app reads, and it names
every archive by absolute URL — which is what let the packs move house without
any already-installed copy of the app noticing.

</details>

---

## Updates

`latest.json` on the newest release is what the app reads to notice a new
version. It tells you, with the note for that version, and waits. **Nothing is
ever installed behind your back**, and an update never touches your documents or
the add-ons you have already installed.

---

## Write IDoc anywhere

You don't need the app to write IDoc. Your editor can highlight it, complete it
and point out mistakes, and an AI assistant can write it correctly once it has
been told the language. Every file below is generated from the IDoc editor's own
catalog of directives and question kinds, so they all agree with the app about
what is valid.

[![Claude](https://img.shields.io/badge/Claude-skill-584bb0?style=for-the-badge)](#claude-code)
[![VS Code](https://img.shields.io/badge/VS%20Code%20%C2%B7%20Cursor%20%C2%B7%20Windsurf-extension-1f1d2e?style=for-the-badge)](#vs-code-cursor-vscodium-windsurf)
[![Vim](https://img.shields.io/badge/Vim%20%C2%B7%20Neovim-plugin-1f1d2e?style=for-the-badge)](#vim-and-neovim)
[![Agents](https://img.shields.io/badge/Codex%20%C2%B7%20Gemini%20%C2%B7%20Copilot-instructions-1f1d2e?style=for-the-badge)](#codex-gemini-cli-copilot-and-other-agents)

| You use | What you get | Install |
|---|---|---|
| **Claude Code**, Claude Agent SDK | A skill Claude loads whenever a task involves IDoc | [one command](#claude-code) |
| **VS Code**, Cursor, VSCodium, Windsurf | Highlighting, completions, 276 snippets, live diagnostics | [one command](#vs-code-cursor-vscodium-windsurf) |
| **Vim**, Neovim | Filetype detection, syntax, comment settings | [one command](#vim-and-neovim) |
| **Codex**, Gemini CLI, Copilot, Cursor, Windsurf | The language spec as the instruction file each one reads | [one command](#codex-gemini-cli-copilot-and-other-agents) |
| **Sublime Text**, JetBrains, Zed | The TextMate grammar | [`editor-support/textmate/`](editor-support/textmate/) |
| Anything else | The whole reference as one text file | [`llms.txt`](../../releases/download/editor-support/llms.txt) |

### Claude Code

Every project on this computer:

```sh
mkdir -p ~/.claude/skills && curl -fL https://github.com/RU-EducationalPlatform/idoc-desktop/releases/download/editor-support/idoc-skill.zip -o /tmp/idoc-skill.zip && unzip -o /tmp/idoc-skill.zip -d ~/.claude/skills/
```

<details>
<summary>Windows PowerShell, one project only, or without a skill</summary>

<br>

```powershell
New-Item -ItemType Directory -Force "$HOME\.claude\skills" | Out-Null; Invoke-WebRequest https://github.com/RU-EducationalPlatform/idoc-desktop/releases/download/editor-support/idoc-skill.zip -OutFile "$env:TEMP\idoc-skill.zip"; Expand-Archive -Force "$env:TEMP\idoc-skill.zip" "$HOME\.claude\skills"
```

For one project, unzip into that project's `.claude/skills/` instead. Or give the
project the instructions as a file, run from the project folder (use `>>` to add to a
`CLAUDE.md` that is already there):

```sh
curl -fL https://github.com/RU-EducationalPlatform/idoc-desktop/releases/download/editor-support/CLAUDE.md -o CLAUDE.md
```

</details>

### VS Code, Cursor, VSCodium, Windsurf

```sh
curl -fL https://github.com/RU-EducationalPlatform/idoc-desktop/releases/download/editor-support/idoc.vsix -o /tmp/idoc.vsix && code --install-extension /tmp/idoc.vsix --force
```

Replace `code` with `cursor`, `codium` or `windsurf` for those editors. You can
also use the Extensions view: the **...** menu, then **Install from VSIX**.

<details>
<summary>Windows PowerShell</summary>

<br>

```powershell
Invoke-WebRequest https://github.com/RU-EducationalPlatform/idoc-desktop/releases/download/editor-support/idoc.vsix -OutFile "$env:TEMP\idoc.vsix"; code --install-extension "$env:TEMP\idoc.vsix" --force
```

</details>

### Vim and Neovim

```sh
for d in ftdetect ftplugin syntax; do mkdir -p ~/.vim/$d && curl -fL https://raw.githubusercontent.com/RU-EducationalPlatform/idoc-desktop/main/editor-support/vim/$d/idoc.vim -o ~/.vim/$d/idoc.vim; done
```

<details>
<summary>Neovim, and Windows</summary>

<br>

Neovim:

```sh
for d in ftdetect ftplugin syntax; do mkdir -p ~/.config/nvim/$d && curl -fL https://raw.githubusercontent.com/RU-EducationalPlatform/idoc-desktop/main/editor-support/vim/$d/idoc.vim -o ~/.config/nvim/$d/idoc.vim; done
```

Windows PowerShell, Vim (for Neovim, set `$dst` to `"$HOME\AppData\Local\nvim"`):

```powershell
$dst = "$HOME\vimfiles"; foreach ($d in "ftdetect","ftplugin","syntax") { New-Item -ItemType Directory -Force "$dst\$d" | Out-Null; Invoke-WebRequest https://raw.githubusercontent.com/RU-EducationalPlatform/idoc-desktop/main/editor-support/vim/$d/idoc.vim -OutFile "$dst\$d\idoc.vim" }
```

</details>

### Codex, Gemini CLI, Copilot and other agents

Run these in the project folder. Each puts the IDoc spec where that tool looks for
instructions.

| Tool | Command |
|---|---|
| **Codex**, and any agent that reads `AGENTS.md` | `curl -fL https://github.com/RU-EducationalPlatform/idoc-desktop/releases/download/editor-support/AGENTS.md -o AGENTS.md` |
| **Gemini CLI** | `curl -fL https://raw.githubusercontent.com/RU-EducationalPlatform/idoc-desktop/main/editor-support/agents/GEMINI.md -o GEMINI.md` |
| **GitHub Copilot** | `mkdir -p .github && curl -fL https://raw.githubusercontent.com/RU-EducationalPlatform/idoc-desktop/main/editor-support/agents/copilot-instructions.md -o .github/copilot-instructions.md` |
| **Cursor** | `mkdir -p .cursor/rules && curl -fL https://raw.githubusercontent.com/RU-EducationalPlatform/idoc-desktop/main/editor-support/agents/.cursor/rules/idoc.mdc -o .cursor/rules/idoc.mdc` |
| **Windsurf** | `curl -fL https://raw.githubusercontent.com/RU-EducationalPlatform/idoc-desktop/main/editor-support/agents/windsurfrules -o .windsurfrules` |

If the project already has one of these files, append with `>>` instead of `-o`.

<details>
<summary><b>Keeping it current</b></summary>

<br>

Run the same command again to update. The files live in
[`editor-support/`](editor-support/) and are also attached to the
[`editor-support`](../../releases/tag/editor-support) release. That release is
marked a pre-release so it never becomes "latest" and never gets in the way of
the app's update feed.

</details>

---

## Reporting a problem

[Open an issue](../../issues/new). Please say what you were doing, which build
you have (**IDoc menu → About**), and what happened instead. A document that
shows the problem helps more than anything else.

<div align="center">
<br>
<sub>IDoc is part of <b>Knowsy</b>, built at Rutgers.<br>
Copyright © 2026. All rights reserved. The app is distributed here as a
binary; no licence to its code is granted.<br>
Bundled with the app: TeX Gyre fonts (GUST Font License) · KiCad symbol and
footprint libraries (CC-BY-SA 4.0) · Arduino AVR core (LGPL 2.1) ·
Typst (Apache 2.0) · Pyodide (MPL 2.0).</sub>
</div>
