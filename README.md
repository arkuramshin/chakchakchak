# ChakChak

ChakChak runs development work as a pipeline of steps. At each step a program or your installed agent CLI does one piece of work and passes its result to the next step. You can build a pipeline for yourself or share it with your team.

ChakChak is a desktop application for macOS, Linux and Windows.

![ChakChak: a pipeline running step by step](media/main.webp)

## What it does

- **Steps.** A step is a skill for your agent, a command, or a group of steps. Groups can hold groups.
- **Parallel work.** Steps that do not depend on each other run at the same time.
- **Constructor.** You build a pipeline from steps and see how they connect.
- **Control.** You confirm a step's result, run the step again, or let ChakChak continue by itself. Questions always wait for you.
- **Journal.** Each step keeps its messages, commands, file changes and questions.
- **Distilling.** A conversation with the agent can be turned into steps you use again.
- **Teams.** Pipelines are files in the repository. Colleagues get them through git and can run and change them.
- **Kits.** A kit adds ready-made pipelines for one field. The OpenSpec Kit is built in.

## Install

### macOS

1. Open [Releases](https://github.com/arkuramshin/chakchakchak/releases) and download the archive for your Mac: `macos-arm64` for Apple silicon, `macos-amd64` for Intel.
2. Unpack it and move `ChakChak.app` to the Applications folder.
3. Open `ChakChak.app` from there.

### Linux

1. Download the **Linux (x86-64)** archive from [Releases](https://github.com/arkuramshin/chakchakchak/releases).
2. Unpack it and add the unpacked folder to your `PATH`.
3. Run `chakchak` in a repository folder.

### Windows

1. Download the Windows archive from [Releases](https://github.com/arkuramshin/chakchakchak/releases).
2. Unpack it and add the unpacked folder to your `PATH`.
3. Run `chakchak` in a repository folder.

Requirements, checksums, the `chakchak` terminal command, update and uninstall: [Install](docs/install.md).

## First run

You need an agent CLI that is installed and signed in. ChakChak finds Claude Code, Codex, Cursor CLI and Qwen Code. You can add another one with **Add agent**.

1. On the Welcome screen, under **Agents**, select your agent. Press **Check**, then **Choose**.
2. Under **Add repository**, enter a folder or press **Choose folder**, then press **Open**.
3. Select a pipeline in **Pipelines** and press **Start**.
4. Open a step to read its journal and answer its questions.

A new run continues by itself: **Auto-continue** is on and confirms each result for you. Switch it off on a step or on the run to check results yourself. Then press **Next** to accept a result or **Restart** to run the step again.

More: [Pipelines](docs/pipelines.md). If the agent is not found or not signed in: [Troubleshooting](docs/troubleshooting.md).

## OpenSpec Kit

The OpenSpec Kit is a set of pipelines for spec-driven development. Specifications use the standard [OpenSpec](https://github.com/Fission-AI/OpenSpec) format and stay usable without ChakChak.

- `sync` writes specifications from the code of a repository and updates them later.
- `connect` links specifications you already have to the code and shows where the two disagree.
- `change` and `jira-change` carry a request to changed code.
- `bug-fix` and `jira-bug` reproduce a bug, fix it and check the fix.

Details and videos: [OpenSpec Kit](docs/openspec-kit.md).

## Documentation

| Page | Contents |
| --- | --- |
| [Install](docs/install.md) | Requirements, download, checksum, the `chakchak` command, update, uninstall |
| [Pipelines](docs/pipelines.md) | Steps, the Hive, the constructor, running a pipeline, auto-continue, distilling |
| [OpenSpec Kit](docs/openspec-kit.md) | Turning the kit on or off, its six pipelines, the files they write |
| [Sharing pipelines](docs/sharing.md) | Team pipelines, copying, import, export, what to commit |
| [Troubleshooting](docs/troubleshooting.md) | Agent sign-in, MCP servers, failed steps, logs, feedback and what it sends |
