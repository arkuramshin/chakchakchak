# Install

ChakChak is a desktop application for macOS, Linux and Windows. This page covers install, the `chakchak` terminal command, update and uninstall.

## Requirements

- Git.
- For skill steps, an agent CLI that is installed and signed in to your account. Steps that are commands need the programs those commands call.

### macOS

- macOS 13 or later.
- Apple silicon (M1 and later) or Intel.

### Linux

- x86-64, glibc 2.34 or later (for example Ubuntu 22.04 or RHEL 9).
- A web browser and `xdg-open`.

### Windows

- 64-bit Windows.
- A web browser.

## Install on macOS

### 1. Download

Open the [releases page](https://github.com/arkuramshin/chakchakchak/releases) and take the files of the latest release.

| Name on the release page | File |
| --- | --- |
| ChakChak \<version> — Mac Silicon (Apple M1 and later) | `ChakChak-<version>-macos-arm64.zip` |
| ChakChak \<version> — Mac Intel | `ChakChak-<version>-macos-amd64.zip` |
| SHA256SUMS | `SHA256SUMS`, the checksums of the archives |

To see which Mac you have, open the Apple menu and choose **About This Mac**. Download `SHA256SUMS` as well if you want to check the archive.

### 2. Check the checksum (optional)

`SHA256SUMS` has one line per archive: the checksum, then the file name. In Terminal, in the folder with the downloads:

```sh
shasum -a 256 ChakChak-<version>-macos-arm64.zip
grep macos-arm64 SHA256SUMS
```

The two checksums must be the same. Use `macos-amd64` for the Intel archive.

### 3. Install

1. Unpack the archive. It holds `ChakChak.app`.
2. Move `ChakChak.app` to the **Applications** folder.
3. Open `ChakChak.app` from there.

Do not run the app from the folder you unpacked it in. macOS can run it from a temporary copy, and then updates cannot be installed.

## Install on Linux

1. Open the [releases page](https://github.com/arkuramshin/chakchakchak/releases) and download the archive labelled **Linux (x86-64)**: `chakchak-<version>-linux-amd64.tar.gz`.
2. To check it, download `SHA256SUMS` too and compare the two checksums:

   ```sh
   sha256sum chakchak-<version>-linux-amd64.tar.gz
   grep linux-amd64 SHA256SUMS
   ```

3. Unpack it into a folder of your own:

   ```sh
   mkdir -p ~/.local/opt
   tar -xzf chakchak-<version>-linux-amd64.tar.gz -C ~/.local/opt
   ```

4. Add the unpacked folder to your `PATH`. Keep its files together.
5. Run `chakchak` in a repository folder. ChakChak opens in your browser.

## Install on Windows

1. Open the [releases page](https://github.com/arkuramshin/chakchakchak/releases) and download the archive for Windows.
2. To check it, download `SHA256SUMS` too. In PowerShell, compare its line for the archive with the output of `Get-FileHash <archive>`.
3. Unpack the archive into a folder you can write to. Keep its files together.
4. Add that folder to your `PATH`.
5. Run `chakchak` in a repository folder. ChakChak opens in your browser.

## The `chakchak` terminal command

On macOS, when `ChakChak.app` starts, it makes a link named `chakchak` to its program. It tries `/usr/local/bin` first and `~/.local/bin` second, and uses the first folder it can write. If the link already points to this app, it is left as it is. If a link points to another copy of the app, it is replaced.

If a file of yours already has the name `chakchak` in that folder, ChakChak keeps your file and makes no link. It also makes none if no folder can be written. Make sure the folder you use is in your `PATH`.

| Command | What it does |
| --- | --- |
| `chakchak` | Opens the current folder in ChakChak. Run it in a repository folder. |
| `chakchak --help` | Shows the help. |
| `chakchak --version` | Shows the version. |

Double-clicking `ChakChak.app` opens the window with the repository chooser.

## Update

### macOS

Open **Settings**. The **About** section shows your **Version**. The **Updates** section has these controls:

- **Check** asks the releases page whether a newer version exists. ChakChak also checks by itself, at most once a day.
- When a newer version exists, the section says "Version \<version> is available." and shows **Update** and **What's new**. **What's new** shows what changed in that version.
- **Update** downloads the archive for your Mac, checks it against the published `SHA256SUMS`, checks that the new app is signed by the same developer team as the installed one, replaces `ChakChak.app` and restarts ChakChak. The page reloads when ChakChak is back.
- **Releases page** appears when the last check could not reach GitHub. It opens the releases page, where you can download a version by hand.

If an update is refused, your installed version stays as it is. These are the reasons:

- A run is active. Press **Update** again when the run stops or waits for your input.
- macOS runs the app from a temporary copy. Drag `ChakChak.app` into **Applications**, open it from there, then press **Update**.
- The folder that holds `ChakChak.app` cannot be written. Move the app to a folder you can write to, or install the new version by hand from the releases page.
- GitHub cannot be reached, or the download failed. Check the connection and press **Update** again.
- The checksum or the signing team does not match. Do not install that download.

To update by hand, install the new version over the old one as in the steps above. Your settings and repositories are kept.

### Linux and Windows

Quit ChakChak, download the new archive and unpack it in place of the old folder. If the folder name changed, change it in your `PATH`. Your settings and repositories are kept.

## Uninstall

1. Quit ChakChak: open **Settings** and press **Quit** in the **Application** section.
2. On macOS, move `ChakChak.app` to the Trash. Then remove the terminal command: find it with `command -v chakchak` and delete that file.
3. On Linux and Windows, delete the unpacked folder and remove it from your `PATH`.

ChakChak leaves these behind. Delete them if you want a clean machine:

- `.chakchak` in your home folder: your settings, the list of recent repositories, the app logs, feedback that was not delivered, and your own skills and `rules.md`.
- `chakchak/` at the root of a repository: its pipelines, kit choices and runs. Keep it if your team uses those pipelines. See [Sharing pipelines](sharing.md).

The `openspec/` folder in a repository holds the specifications. It is in the standard OpenSpec format. ChakChak does not remove it.
