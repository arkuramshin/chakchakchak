# Pipelines

A pipeline is a set of steps with connections between them. You build it once and run it as often as you need. This page covers steps, the Hive, the constructor, running a pipeline, the step journal and the controls on a step.

Related pages: [Sharing pipelines](sharing.md), [OpenSpec Kit](openspec-kit.md), [Troubleshooting](troubleshooting.md).

## Steps

A step does one piece of work. It has a name, one or more inputs and one or more outputs. A step has one of three bodies:

- **Agent (skill)**: an agent runs written instructions. The step runs in your installed agent CLI, in your repository, with your own login. A skill step can be tied to an MCP server of the outside system it works with, for example a task tracker.
- **Command**: a program runs in the repository. A command step is built from actions: **Program**, **Question**, **Journal entry** and **Finish with result**. **Question** pauses the step and asks you in the journal. **Journal entry** writes a line to the journal. **Finish with result** names the output that carries the result on.
- **Group**: a step that holds other steps. Groups can hold groups. Open a group to work on the steps inside it.

Connections carry a result from an output of one step to an input of another. An input is either the start of the run or a named output of another step. A step starts when everything it takes input from has finished and a result has arrived for it. A step with no declared output has one named `done`.

A step can also have a short label and a one-line description. The label is one to three letters or digits and appears on the step's cell in place of its name. The description is shown at the top of the step in a run.

## The Hive

The Hive is the field of cells on the left of the screen. On Main, each flower is a collection: **Runs**, **Pipelines** and **Files**. The centre of a flower stands for the collection and each petal for one item in it.

Inside a run, each step is a cell. The colour of a cell's edge shows the state of the step and of everything inside it. Press a cell to select it. Press it again, or press Enter, to open it. Opening a group shows the steps inside it. Use **Up** to go back to the parent. The workspace beside the Hive shows the page of the selected item.

A step is in one of these states: not started, running, waiting for you, or done. A step waits for you when it has a question, a result to confirm, or when it failed, was stopped or was interrupted. The status in the top bar and the **Waiting for you** list point to such steps.

## Build a pipeline in the constructor

1. On Main, the screen of an open repository, press the centre of the **Pipelines** flower twice to open **New pipeline**. To change an existing pipeline, select its petal and press Enter.
2. Enter a name, such as `my-workflow`. Start with a lowercase letter. Use lowercase letters and digits, with a single hyphen between words.
3. Choose a starting point under **Start from** and select **Create**.
4. Select **Add step** and name the step with the same rules.
5. For **Agent (skill)**, write what the agent must do. For **Command**, select **Add action** and choose an action.
6. Connect the step's input to the start or to a named output of another step. Name each output that can pass a result on. Drag steps to change their order.
7. Add the remaining steps. Select **Open group** to work inside a group.
8. Fix any problems listed under **Fix these problems to save**.
9. Select **Save**. Select **Discard edits** to return to the saved version. Then select **Start** to run the pipeline.

Other things the constructor does:

- A pipeline that ChakChak ships with is read-only. Select **Create a copy** to edit it.
- **Save to collection** keeps a step for reuse. **Collection** under the step type inserts a saved step into another pipeline.
- **Add pipeline** copies another pipeline into the one you are editing. See [Sharing pipelines](sharing.md).
- Open runs keep the version of the pipeline they started with. New runs use the saved version.
- A pipeline with an open run cannot be renamed or deleted. Close its open runs first.

### Start parameters

A pipeline can ask for values before it starts. Each parameter has a name, a title, a hint, a kind and an optional flag. The kinds are **Text**, **Multiline text**, **Choice** and **Switch**. Steps read the answers from the start message as `params.<name>`. For a skill step with an MCP server, **Start** also asks you to choose one of your servers or **Without connection**, and optionally one of your own skills or **Without skill**.

### The manifest

A pipeline is stored as a folder with a `pipeline.yaml` file and its skills. A small example:

```yaml
name: short-report
description: Writes a short report from a question.
params:
  - name: topic
    title: Topic
    kind: text
steps:
  - name: draft
    input: [start]
    output: draft
    skill: draft-report
  - name: review
    input: [draft.draft]
    output: reviewed
    skill: review-report
```

Each skill, such as `draft-report`, is a folder `skills/draft-report/` with a `SKILL.md` file in the pipeline folder. Unknown keys are refused, and the constructor lists the reason.

## Run a pipeline

1. Choose and check an agent on the Welcome screen, then open a repository. See [Troubleshooting](troubleshooting.md) if the check fails.
2. On the **Runs** flower, use **Run pipeline** and choose a pipeline. Or select a pipeline on **Pipelines** and press **Start**.
3. Fill in the start parameters, if there are any.
4. The run opens on its steps. Open a step to follow it.

Ended runs are listed under **Archive**. The five latest keep all their details. Older ones are reduced to a short record. Only one run executes at a time. If another run is executing, wait for it to finish or to pause for your input, or stop it.

**New task** on the **Runs** flower starts a conversation with the agent instead of a pipeline run.

## The step journal

Open a step to see its journal. The journal shows what happened in the step:

- messages between you and the model;
- work cards for each command and each skill turn, with the changes made to files;
- questions, each with your answer after it;
- single lines such as queued, stopped or failed.

If a step ran more than once, choose the execution from the header. Earlier executions are read-only. Send a message to a skill step with **Send**. A message to a failed step, or to one that finished without a result, continues the same session.

**Diffs** on the run shows the file changes recorded by its steps.

When the model asks for permission to use a tool, you can answer **Allow**, **Deny** or **Allow always**, and sometimes **Allow for this session**. **Allow always** is not limited to this step: it also sets **Permissions** in **Settings** to **Allow always**, or **MCP access** for a tool of an MCP server. A sign-in request or a silent model also appears as a question in the journal.

## Stop, Next, Skip step and Restart

A skill step offers a result when it finishes its work. With auto-continue on, the result is confirmed at once. With it off, the result waits for you. Each control acts on the step and on the steps inside it.

- **Stop** stops the step and the steps inside it. Other branches keep running. **Stop** on the run stops every running step and holds the run.
- **Next** confirms the offered result and passes it to the connected steps. It is disabled when there is nothing to confirm. On the last output of the pipeline, **Next** ends the run.
- **Skip step** closes the step and passes an empty message through its output. It is offered when the step failed, was interrupted, finished without a result or waits with a question. It is not offered after you stopped the step yourself. ChakChak asks you to confirm and, when the step has several outputs, to choose one. The work done so far stays in the journal.
- **Restart** runs the step again in a new session, using the last message the step received, and runs the steps inside it again. If the run is still in progress, ChakChak asks you to confirm. Earlier work stays in the history. Restart does not undo changes to files.
- **Close** on the run ends it for good. Its history stays, but it cannot be resumed.

A failure does not close the run. The step waits for you to choose what to do.

### Going on after a stop or a restart of ChakChak

If you quit ChakChak during a run, the run is held when you open it again, and the steps that were running are marked interrupted. To go on, open the stopped or interrupted step and press **Restart**. The run goes on from there. If several steps were stopped or interrupted, restart each of them.

You can also send a message to a stopped skill step to continue its session. This continues only that step. It does not lift the hold of the run.

## Auto-continue

**Auto-continue** presses **Next** for you. There is one switch on the run and one on each step. A new run starts with all of them on. A switch on the run or on a group applies to everything inside it.

- Switch a step off to check its result yourself. A skill step with the switch off also waits before it starts, until you press **Send**.
- Switch a waiting step on to pass its result on at once.

Auto-continue never answers a question and never skips a step. A failure waits for you whatever the switch is.

## Parallel steps and repeats

In the constructor, steps are shown in numbered stages. Steps in one stage run at the same time. Each starts as soon as the steps it takes input from are done. To place a step in its own stage, drop it on **Drop here to give the step its own stage**.

A step started from one output by two or more steps begins parallel branches. All branches must rejoin in a step that takes the output of every branch, and every output inside a branch must lead to a step. The constructor reports a problem otherwise.

To repeat a step over a list, choose **For each item** and enter the name of the incoming message field that holds the list. The step runs once for each item and gives its one output when all items are done. Each item has its own journal and its own **Restart**. An empty list finishes the step at once. A repeating step must have exactly one output and cannot sit inside another repeating step.

An output can also lead back to the step itself or to a step above it. The step then runs again.

The number of requests sent to the model at once is limited per agent. Change **Maximum concurrent requests** in **Settings**.

## Distill steps

A conversation can turn its work into steps you can reuse.

![Distilling steps from a conversation into the collection](../media/distilate.webp)

1. Start a conversation with **New task** and work on your task with the agent.
2. In the conversation header, select **Distill steps**. The agent looks for reusable steps in the conversation and proposes them under **Proposed steps**.
3. Ask the agent in the same conversation for changes. Each proposal shows its instructions or command, inputs, files and completion criterion. Use **Edit step** to change one.
4. Select **Save** for one step or **Save all**. The steps go to the collection of the repository. A step with missing parts is marked **Needs review** and cannot be saved until you complete them. ChakChak refuses steps that contain secrets.
5. Add a saved step to a pipeline in the constructor with **Add step**, **Collection**.

If a save is refused, the reason goes back to the agent and it sends a corrected set. Select **Finish** to end the conversation. Its history stays available.
