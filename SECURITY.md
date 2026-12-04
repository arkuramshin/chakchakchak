# Security

ChakChak is a local app: it runs a command-line agent chosen by the user over the user's repository. The app itself does not go online: no telemetry, update checks or feedback sending. The web UI works only inside the computer (`127.0.0.1`) and opens with a key created at each launch.

The app does not read, store or send model credentials or API keys: it has no fields for them and no hard-coded secrets. Sign-in is done by the agent's own CLI. An adapter works only if that CLI is installed and the user has selected it. The agent itself reads the project code and sends it to its model provider, so allow only an approved agent.

All data stays on the machine: `~/.chakchak/` and the `chakchak/` folder in the repository. Git is used locally only; the app never pushes.

Every macOS release is signed with an Apple Developer ID certificate and checked by Apple (notarization); after publication the downloaded build is verified by Gatekeeper and the files are checked against SHA256SUMS.
