# Troubleshooting

Each section starts with what you see in ChakChak and then says what to do.

- [The agent is not found or not signed in](#the-agent-is-not-found-or-not-signed-in)
- [A step waits for sign-in or is silent](#a-step-waits-for-sign-in-or-is-silent)
- [MCP servers](#mcp-servers)
- [A step failed, stopped or was interrupted](#a-step-failed-stopped-or-was-interrupted)
- [macOS blocks a folder](#macos-blocks-a-folder)
- [A repository is locked](#a-repository-is-locked)
- [Where the logs are](#where-the-logs-are)

## The agent is not found or not signed in

ChakChak runs every model step in your own agent CLI, with your own login. Agents are listed on the Welcome screen under **Agents**.

### You see "Not found on this machine" or "Could not find ... on this computer"

The agent program is not installed, or ChakChak cannot find it.

- Install the agent CLI.
- If it is installed in an unusual place, add it: under **Add agent** enter the program name or its full path and press **Add**.
- Press **Check**.

### You see "... could not sign in"

The notice reads: check the credentials in the CLI, then try again.

- Sign in to the agent CLI in an ordinary terminal. ChakChak does not sign in for you.
- On macOS, when **Check** finds you signed out, ChakChak opens a Terminal window with the agent's sign-in command. Elsewhere the command is shown in the notice.
- Press **Check** again.

### You see "Sign-in status unknown", "Check failed" or "Needs a check"

- Press **Check** next to the agent. The status changes to "Agent check passed" when the agent works.
- The check also refreshes the agent's model list, skills and MCP servers.

### The check never finishes on macOS

The agent may be waiting for access to a folder. Allow access in System Settings > Privacy & Security, or use a repository outside protected folders. Then press **Check** again.

### "Choose an agent before opening a repository folder"

Select an agent on the Welcome screen, then open the folder again.

## A step waits for sign-in or is silent

Some waits appear inside a step's journal and need an answer from you.

- **Sign in to the model provider, then press Continue to retry.** Press **Sign in**, finish signing in, then press **Continue**.
- **The model is silent.** The agent printed nothing for a while. Press **Wait** to keep waiting. Press **Stop** to stop the step, then **Restart** to run it again.
- **The model finished without a result.** Press **Restart** or **Skip step**, or send the model a message in the step's message field.
- **Allow ...?** The agent asks permission for a tool. Answer with **Allow** or **Deny**. To stop these questions, set **Permissions** to **Allow always** in **Settings**.

## MCP servers

A skill step can work with an outside system through an MCP server. Before a run, the Start screen shows **Connections**. For each one, choose one of your MCP servers or **Without connection**.

### You see "The agent didn't report its MCP servers"

On the Welcome screen, select the agent and press **Check**. The list under **MCP** refreshes.

### You see "Choose a server or select 'Without connection'"

A connection is not chosen yet. Choose a server, or **Without connection**, then start the run.

### A server is not in the list

ChakChak offers only the MCP servers your agent CLI reports. Configure the server in the agent CLI, then press **Check** on the Welcome screen.

### The agent keeps asking about MCP tools

**MCP access** in **Settings** has two values: **Ask** and **Allow always**.

## A step failed, stopped or was interrupted

Open the step to read its journal. A step ends as one of these:

- **Failed.** "Step ... failed. Press Restart to run it again." The top bar **Errors** button also lists failures.
- **Stopped.** "Step ... was stopped. Press Restart to run it again." You or **Stop** ended it.
- **Interrupted.** "Step ... was interrupted by an application restart. Press Restart to run it again." ChakChak was closed while the step ran. Reopening an unfinished run holds it and marks the interrupted work.

What to do:

- **Restart** runs the step again, and the steps inside it, with the last message the step received. Earlier work stays in the history. If steps are still running, ChakChak asks you to confirm first.
- **Skip step** closes the step and passes an empty message through its output. Use it when the step is not needed.
- **Next** confirms a result the step has offered.
- For a stopped, failed or no-result model step you can also send a message. The step continues the same session. If the agent refuses to resume, only **Restart** remains.
- A failed command step stays open with **Restart** and **Skip step**. A command fails when it exits with an error, is killed by a signal, or returns an invalid or a second result.
- "The step ... has no result to pass on" means a later step waits for a step that failed, stopped or was interrupted. Press **Restart** or **Skip step** on that step.

The failure never ends the run. A started step always allows **Next**, **Restart** and **Skip step**.

### Network errors

- "... could not connect to its service over the network": check that the machine can reach the service the agent uses, then try again. The journal shows "Network retry" while ChakChak retries.

### The program was not found

"The program ... was not found on this machine. Install it, then open this page again."

### Leaving a run

To go back to the Welcome screen while a run executes, ChakChak asks you to stop it: **Stop and leave**. Your work is saved and you can resume the run later. **Stop** on the run holds it. **Close** ends an abandoned run for good; its history stays readable, but it cannot be resumed.

### A Git lock

"A Git lock prevented this operation." Wait for the other Git process to finish, then try again. If none is running, check **Details** for a leftover lock file such as `.git/index.lock` and remove it.

## macOS blocks a folder

You see "No access to the folder" or "macOS blocked ChakChak from reading ...".

- Press **System Settings** in the notice, or open System Settings > Privacy & Security > Files and Folders.
- Allow ChakChak to access the folder.
- Open the repository again.

While a repository opens, macOS may show a prompt to allow access to the folder. Allow it.

## A repository is locked

On the Welcome screen a repository shows **Locked** when a run executes in another repository. Only one run executes at a time. Press **Go to the run** to see it, or wait until it ends or stop it.

A repository marked **Waiting for you** has a run that needs an answer.

## Where the logs are

All logs are plain text files. Secrets are masked before they are written.

- Application journal: `~/.chakchak/runtime/logs/journal.log`. It holds the current launch. The previous launch's journal stays beside it as `journal.<launch id>.log`. Older ones are removed.
- Run journal: `<repository>/chakchak/runs/<run>/journal.log`, inside the repository. It holds one line per event of that run.
- Model call texts that ChakChak kept stand in a `calls/` folder next to the journal that refers to them.
- A finished run may be reduced to a short record. Its step journal then shows "Details of this run were removed after it ended."

In Finder, press **Shift-Command-G**, enter `~/.chakchak/runtime/logs/` and open `journal.log` in a text editor.
