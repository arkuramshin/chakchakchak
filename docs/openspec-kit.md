# OpenSpec Kit

The OpenSpec Kit is a built-in set of pipelines for spec-driven development. It writes specifications from the code of an existing repository, links specifications you already have to the code, and carries a change or a bug fix from a request to finished code.

The specifications use the standard [OpenSpec](https://github.com/Fission-AI/OpenSpec) format. They stay usable if you stop using ChakChak. ChakChak includes the OpenSpec tool it needs.

The kit has six pipelines:

| Pipeline | What it does | Where you start it |
| --- | --- | --- |
| `sync` | Writes specifications from the code, or updates them. | **Sync** in **Files** |
| `connect` | Links existing specifications to the code and reports where they disagree. | **Connect** in **Files** |
| `change` | Turns a request into a change, implements it and archives it. | **Pipelines** |
| `jira-change` | The same, starting from a Jira issue. | **Pipelines** |
| `jira-bug` | Reproduces a bug from a Jira issue, fixes it and checks the fix. | **Pipelines** |
| `bug-fix` | The same, starting from your own description of the bug. | **Pipelines** |

All six can also be started from **Runs** with **Run pipeline**.

None of these pipelines has a step that commits or pushes, with one exception: when `sync` has to create a Git repository, it makes a first commit. Review the changes in the repository and commit them yourself.

For how steps, **Next**, **Restart** and auto-continue work, see [Pipelines](pipelines.md). Skill steps run in your installed agent CLI; see [Troubleshooting](troubleshooting.md) if it is not signed in.

## Turning the kit on or off

The kit is on in a repository that has an `openspec` folder. It is also turned on when you first open a repository that has no `openspec` folder and no earlier runs. ChakChak stores the choice in the repository, in `chakchak/kits.json`.

**Settings**, section **General**, has two switches. Each is shown only where it applies.

- **OpenSpec in this repository** shows or hides the kit's pipelines and its action in **Files**. It is there for a repository where the kit was chosen at first opening, until the first Sync or Connect run. It is disabled while a run executes.
- **OpenSpec**, with the hint "Offer OpenSpec in repositories without an openspec folder", applies to your whole computer. It decides whether **Files** offers **Sync** in a repository where the kit is off and no choice was made at first opening. It does not change the choice made at first opening.

Turning the kit on or off deletes nothing. Existing files stay as they are.

## Sync

Sync writes a specification for each capability of the code, checks it against the code, and keeps the results so that a later Sync reuses what has not changed.

Sync and Connect read Go, Java, JavaScript, TypeScript, Kotlin, Objective-C, Python and Swift.

![Sync: the steps of the sync pipeline, from the project settings to the report](../media/sync.webp)

Start it with **Sync** in **Files**. Its steps, in order:

1. `prepare` checks that Git and OpenSpec are set up in the repository and sets up what is missing. A new Git repository gets a first commit.
2. `context` asks for **Project description** (optional), **Spec language** and **Spec format**, and saves them in the repository. Leave **Spec format** empty for the standard format.
3. `scope` asks which folders and files to process, then lists the declarations in them.
4. `candidates` proposes a capability for each selected file that has none. It passes at once when every file has one.
5. `capabilities` shows the capability tree. You put each file in a capability or out of scope. Documents that are no longer needed are removed only with your approval.
6. `specs` writes the specification of each unit, one per capability, then checks it against the code in a separate session. A unit that cannot be finished becomes an open issue and does not stop the others.
7. `coverage` counts which code the specifications describe and lists findings and open issues.
8. `uncovered` decides what to do with each finding, for example to correct a specification or to leave an open issue.
9. `route` chooses the way on. A file that may belong elsewhere opens the capability tree again (`relayout`). A correction alone goes straight to `fix`, which rewrites and re-checks the affected units, and `recount` counts again.
10. `links` binds the specifications to the exact code they describe and saves the bindings in the repository.
11. `report` shows which units were written, reused or retired and the open issues. You confirm it and the run ends.

Run Sync again after the code changes. Units whose code did not change are reused.

## Connect

Use Connect when the repository already has specifications written without ChakChak. Connect links them to the code and leaves their text as it is.

![Connect: linking existing specifications to the code](../media/connect.webp)

**Files** offers **Connect** when the repository has specifications that Connect can read: at least one non-blank UTF-8 text file under `openspec/specs/` whose name does not start with a dot. If there is none, add a specification or run Sync first.

Steps:

1. `prepare` reads the specification documents and saves a copy to check the links against.
2. `scope` asks which source files to process and lists their declarations.
3. `match` finds the documents that describe the code of each file. Groups where neither the files nor the documents changed since the last time are left out.
4. `bind` links declarations to exact phrases of the documents, then checks every link in a separate session. A link either matches, or the code contradicts the phrase. Declarations with no behaviour of their own are marked as such and checked too.
5. `report` saves the links and the report, shows what is linked, not described, contradicted or unfinished, and waits for you to confirm it.

Do not edit the specifications while Connect runs. If one changes, Connect puts the original back, keeps the changed version under `chakchak/openspec/connect/restored/` and names it in the report. The next Connect clears that folder, so copy out what you need first.

After a run, **Files** shows that the specifications are linked to the code, with an **Open report** action. Run Connect again after changes.

## Change

`change` turns a request into an OpenSpec change, implements it in the repository and archives it.

![Change: from a request to an archived change](../media/change.webp)

Start it from **Pipelines** with **Start**. Fill in **Requested change**, the text of what should change.

Steps:

1. `proposal` creates the change and writes its proposal: what changes and why. It asks you to review it.
2. `specs` writes the delta specifications: the behaviour the change adds, modifies, removes or renames. It asks you to review them.
3. `design` writes the design document: how the change will be built. It asks you to review it. `specs` and `design` both follow `proposal`.
4. `tasks` writes the task list from the delta specifications and the design. Each task names the Requirements it serves, the files it touches and how to check it. A check then confirms that every Requirement has a task and that the tasks name no unknown one. Problems go to a fix. If some remain after the fix, ChakChak lists them and asks you to fix again or continue.
5. `examples` shows each open task with sample files and skills to choose from and waits for you to confirm. Your choice is written into the task list. It passes without asking when no task is open.
6. `apply` implements the open tasks one after another, checks each one and ticks it in the task list. It asks you where a task is unclear or cannot be done.
7. `archive` validates the change, applies its delta specifications to the specifications of the repository and moves the change to the archive.

## Jira and bug pipelines

`jira-change` and `jira-bug` can read Jira through an MCP server of your agent. `jira-change` can also read Confluence and Figma. `bug-fix` needs none of them.

When you start `jira-change` or `jira-bug`, the start form has a **Connections** section. For each connection the pipeline names, choose an MCP server, or select **Without connection**. A text field under a connection takes what the pipeline asks for, such as a Jira issue URL. An optional **Notes** field takes details or links. If you have no Jira issue link or key, you can describe the change or the bug in full there.

When a step cannot reach Jira, Confluence or Figma, or finds no page or link, its instructions tell it to ask you to paste the content, give the link, or say there is none.

### jira-change

1. `jira` reads the Jira issue and saves it.
2. `confluence` reads the Confluence pages given at Start or linked in the issue and saves them. You can answer that there is none.
3. `figma` looks for Figma links given at Start, in the issue and in the pages, and saves what the designs show. It passes without asking when there is no link.
4. `proposal`, `specs`, `design`, `tasks` and `examples` write the same files as in `change`, using what the first three steps saved. They run one after another and ask you only where something is unclear.
5. `next-task` picks the next open task. `task` implements it, checks it and ticks it. They repeat, each task in its own session, until no open task is left.
6. `archive` validates the change and moves it to the archive.

### jira-bug and bug-fix

Both reproduce a bug, find its cause, fix it and check the fix. They are meant to leave the specifications as they are.

1. `jira-bug` starts with `jira`, which reads the Jira issue. `bug-fix` has no such step: its `reproduce` step saves the bug you describe in **Bug description** (what you did, what you expected, what happened).
2. `reproduce` writes a failing automated test, or a script where the project has no tests. It asks you for what is missing when it cannot reproduce the bug.
3. `cause` finds the root cause and writes it down with the behaviour the specifications intend. It changes no code. If a specification is wrong or silent, it asks you about the intended behaviour. To change the specification itself, use `change`.
4. `fix` changes the code at the root cause and keeps the reproduction test.
5. `prove` runs the reproduction, the tests and the checks of the project and reviews the fix against the cause, in a separate session. If it has findings, the run goes back to `fix`. Without findings the run ends.

## What lands in the repository

Specifications and changes, in the standard OpenSpec layout:

- `openspec/specs/`: the specifications. Sync writes them. Connect reads them.
- `openspec/config.yaml`: the OpenSpec configuration.
- `openspec/changes/<change-id>/`: a change in progress. `archive` moves it to `openspec/changes/archive/`.

ChakChak's own files, under `chakchak/`:

- `chakchak/kits.json`: whether the kit is on in this repository.
- `chakchak/openspec/`: what Sync keeps between runs.
- `chakchak/openspec/evidence/<capability>/trace.jsonl`: which code each specification written by Sync describes.
- `chakchak/openspec/traces/<document path>.jsonl`: one trace file per linked document, written by Connect.
- `chakchak/openspec/connect/`: the Connect state, including `report.md`.
- `chakchak/openspec/issues/<KEY>/`: the working files of an issue: `issue.md`, and as the pipeline proceeds `confluence.md`, `figma.md`, `reproduce.md`, `cause.md` and `proof.md`. `<KEY>` is the Jira key. Without a Jira issue it is `TASK-<n>` in `jira-change` and `jira-bug`, and `BUG-<n>` in `bug-fix`.

The bundled pipelines are read-only. To adapt one for your team, copy it: see [Sharing pipelines](sharing.md#copying-and-adapting-a-kit-pipeline).
