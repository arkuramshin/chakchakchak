# Sharing pipelines with a team

A team pipeline is one folder inside the repository. Committing the folder shares the whole procedure: the steps, their skills and their scripts. Teammates who open the same repository in ChakChak see the pipeline in their **Pipelines** list.

Other pages: [Pipelines](pipelines.md), [OpenSpec Kit](openspec-kit.md), [Installing ChakChak](install.md), [Troubleshooting](troubleshooting.md).

## What ChakChak keeps, and where

ChakChak writes everything it keeps for a repository into one folder at the repository root, `chakchak/`. It writes nothing else into your repository, apart from what a kit adds (see [What a kit adds outside `chakchak/`](#what-a-kit-adds-outside-chakchak)).

| Path | Holds | Shared through git |
| --- | --- | --- |
| `chakchak/pipelines/<name>/` | One team pipeline: `pipeline.yaml` and its resource files, such as skills and scripts | Yes |
| `chakchak/steps/<name>/` | Steps saved to the collection, for reuse in other pipelines | Yes |
| `chakchak/kits.json` | Which kits are on for this repository | Yes |
| `chakchak/openspec/` | State of the OpenSpec Kit for this repository | Yes |
| `chakchak/skills/` | Skills of the project that a step can use | Yes |
| `chakchak/rules.md` | Standing rules of the project, given to every step | Yes |
| `chakchak/runs/` | The runs: records, journals and outputs of each run | No, ignored |
| `chakchak/.gitignore` | One line, `/runs/` | Yes |

The `chakchak/` folder is not part of your source code. Scopes and source selection never include it.

### What stays on your machine

These live in your home folder, in `~/.chakchak/`, or in the app. They are never part of a repository:

- App settings, including the list of recent repositories.
- Logs of the app and the feedback queue.
- Your personal skills in `~/.chakchak/skills/` and your personal rules in `~/.chakchak/rules.md`. A step reads your personal rules first, then the project's rules, if both exist.
- The skills of your agent CLI. A step can use them, but they stay with the agent CLI.
- Your choices at **Start**: the MCP server and the skill you bind to a pipeline, and the text you type into its parameters. They are saved with the run, and runs are not shared.

### What ChakChak puts into `.gitignore`

ChakChak never edits the `.gitignore` at the root of your repository.

It keeps its own file, `chakchak/.gitignore`, with one line:

```
/runs/
```

The file is created when ChakChak first makes the runs folder, and it is kept before the first commit that ChakChak makes in a folder that had no git repository. If the file already exists, the line is added once; a line that already names the runs folder is left as it is.

Everything else in `chakchak/` is not ignored. Commit it together with the rest of your work.

## Team pipelines in the repository

1. In **Pipelines**, create a pipeline in the constructor and select **Save**.
2. Commit `chakchak/pipelines/<name>/` and push, as you do with any other files.
3. A teammate pulls. The pipeline appears in their **Pipelines** list, in the **Team** group.

Pipeline names start with a lowercase letter and use lowercase letters, digits and single hyphens, as in `my-workflow`.

A skill step keeps its skill in the pipeline folder, under `skills/`. When you choose an existing skill for a step, ChakChak copies it into the pipeline folder, so teammates get the same text. A script of a command step lives in the folder as well.

What the folder does not carry:

- MCP servers. A step names an MCP server and may show a hint for the person who starts the run. Each person binds the name to one of their own servers at **Start**.
- Skills bound at **Start**. The pipeline names a slot. Each person picks their own skill for it, or **Without skill**.

A pipeline with a broken definition is shown in the list with the reason, and it starts no work.

## Copying and adapting a kit pipeline

Pipelines that come with a kit, such as the OpenSpec Kit, are listed as **Bundled, read-only**. They show a lock and cannot be edited. To adapt one:

1. Open the pipeline in **Pipelines**.
2. Select **Create a copy**.
3. Enter a name for the copy. The name must not belong to another pipeline.
4. Select **Create a copy** again. The copy is saved at once as a team pipeline in `chakchak/pipelines/<name>/`.
5. Edit the copy in the constructor and select **Save**.

You can also open **New pipeline** and choose a **Copy of ...** entry under **Start from**.

A copy is an ordinary team pipeline. It is not linked to the original, so later changes to the original do not reach it.

## Exporting a pipeline

Export writes one pipeline, with all its resource files, into a new folder outside the repository. Use it to send a pipeline to a person or a repository that does not share your git history. Own and bundled pipelines can both be exported.

1. In the **Pipelines** list, select **Export**.
2. Under **Pipeline**, choose the pipeline.
3. Under **Folder**, type a folder or select **Choose folder**. The folder must be outside the repository.
4. Select **Export**.

ChakChak creates a subfolder with the name of the pipeline in the folder you chose and shows the path it wrote. It never replaces a folder that already exists. If the chosen folder is inside the repository, it refuses and says so.

## Importing a pipeline

Import takes an exported folder into the repository as a new team pipeline.

1. In the **Pipelines** list, select **Import**.
2. Under **Folder**, type the folder or select **Choose folder**.
3. Select **Import**.

The folder must hold `pipeline.yaml` at its top level, or in exactly one subfolder of it. The pipeline gets the name written in `pipeline.yaml`. If a pipeline with that name already exists, nothing is replaced and ChakChak says so.

A folder of another format is read through a kit that is on and offers that format. When more than one format is offered, a **Format** field appears. If no enabled kit can read the folder, ChakChak refuses it and asks for a folder that ChakChak exported.

## Nesting pipelines

A pipeline can reuse another pipeline's steps. In the constructor:

1. Select **Add pipeline**.
2. Under **Choose a pipeline to copy**, pick a pipeline. Team pipelines are listed under **Pipelines**, bundled ones under **Built-in**.
3. Under **Attach the copy to an output**, pick the step output the copied steps take their input from.
4. Review the preview of the new connections and confirm.

The steps, start parameters and resource files of the chosen pipeline are copied into the pipeline you edit. The copy is not linked to its source: editing one never changes the other. Select **Save** to keep the result. A pipeline with no steps, or one with validation problems, cannot be copied.

Inside one pipeline you can also group steps and put groups inside groups. See [Pipelines](pipelines.md).

## What to commit

Commit:

- `chakchak/pipelines/`, the pipelines of the team.
- `chakchak/steps/`, the saved steps.
- `chakchak/kits.json` and `chakchak/openspec/`, so teammates see the same kit setup and state.
- `chakchak/skills/` and `chakchak/rules.md`, if you use them.
- `chakchak/.gitignore`.
- The results the kits write outside `chakchak/`, such as `openspec/` (see below).

Do not commit:

- `chakchak/runs/`. It is already ignored.
- Anything from `~/.chakchak/`.

A step runs in your repository, and the files it changes are ordinary changes in your working tree. ChakChak stages and commits on its own only when Sync creates a git repository in a folder that had none. Every other commit is made by you, or by a pipeline step that was written to do it.

### What a kit adds outside `chakchak/`

- The OpenSpec Kit writes its results, the specs and changes, into `openspec/`. This is ordinary OpenSpec content that you can keep working with without ChakChak.
- With the OpenSpec Kit on, saving a pipeline can also write its files in the OpenSpec schema format, under `openspec/schemas/<name>/`. Delete and rename act on those files too. Commit them with the pipeline.

Turning a kit on or off deletes nothing. Its files stay as they are while the kit is off.
