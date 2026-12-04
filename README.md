# ChakChak

**ChakChak is a workflow builder.**

macOS, Linux and Windows. Client-server deployment is possible.

![ChakChak: a pipeline running step by step](media/main.webp)

## What it does

- You set a sequence of steps for yourself or for your team. Each step is one action of a program or AI.
- ChakChak algorithms track the dependencies between steps and run independent steps in parallel.
- You share a ready process with colleagues, and they use and improve it. This is how the team gets a shared library of processes.
- When you are on vacation, colleagues continue your work with your process. A newcomer goes through your process step by step and gets up to speed faster.
- You see the timing of each step, errors and extra steps, not only in your own processes but in your colleagues' processes too.
- You compare your process with your colleagues' processes. Statistics show which way is faster and more reliable.
- In ChakChak you can distill your skills. They become a company asset, open to further optimization.
- Your processes and your colleagues' processes make up department processes, and department processes make up the processes of the whole company.
- In the visual editor you build a pipeline of any scale and any depth of nesting, and the overall diagram stays simple and clear.

## Kits

For any field you can add a **Kit, a set of processes and tools**: accounting, purchasing, sales, marketing, HR and any other.

For example, the **OpenSpec Kit** is a built-in set for the full cycle of spec-driven development (SDD). Specifications use the standard [OpenSpec](https://github.com/Fission-AI/OpenSpec) format.

- From the code of an existing project you can generate high-quality master specs.
- If you already have master specs, you can link them to the code and see where the implementation differs from the description.
- Vanilla OpenSpec schemas can be modified, and skills, MCP servers and shell commands can be attached to any step.
- For each task, a script picks examples from the codebase and the skills it needs.
- Specifications are stored in the standard OpenSpec format. You can keep working with them without ChakChak.
- Deep coding (the killer feature and my pride :D)
- Clear harness
- A handy editor with chat.
- Real-time sync of code and specs.

Details and videos: [OpenSpec Kit](docs/openspec-kit.md).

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

## Documentation

| Page | Contents |
| --- | --- |
| [Install](docs/install.md) | Requirements, download, checksum, the `chakchak` command, update, uninstall |
| [Pipelines](docs/pipelines.md) | Steps, the Hive, the constructor, running a pipeline, auto-continue, distilling |
| [OpenSpec Kit](docs/openspec-kit.md) | Turning the kit on or off, its six pipelines, the files they write |
| [Sharing pipelines](docs/sharing.md) | Team pipelines, copying, import, export, what to commit |
| [Troubleshooting](docs/troubleshooting.md) | Agent sign-in, MCP servers, failed steps, logs, feedback and what it sends |
| [Security](SECURITY.md) | What the app does and does not do with the network, credentials and data; release signing |
