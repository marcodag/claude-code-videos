# Claude Code Videos

Code and files from my YouTube channel, where I build small, useful apps with Claude Code, on camera.

Everything here is open source (MIT). Take it and make it yours.

## Videos

| Folder | Video |
|---|---|
| [video-01-claude-code-setup-ubuntu](video-01-claude-code-setup-ubuntu/) | My Claude Code setup on Ubuntu (Node, global rules, permissions, skills, hooks) |
| video-02 (planned) | Wordle clone with Claude Code. Its environment setup (Java, Android Studio, emulator) is at the end of this README |

Each video has its own folder. More will be added as the channel grows.

---

# Video 1: Claude Code setup on Ubuntu

Ubuntu 20.04 or newer, 4 GB RAM or more. Claude Code needs a paid Claude plan (Pro, Max, Team or Enterprise) or a Console (API) account. The free claude.ai plan does not include it.

Run the steps in order, in the same terminal. Everything in Video 1 was checked against the official docs on 2026-12-11. Check the versions again before you copy them.

## 0. Tools the installers need

```bash
sudo apt update
sudo apt install -y curl jq
```

## 1. Node 26 with nvm

The system Node of a fresh Ubuntu is too old (18.x). Expo needs Node 22.13 or newer. This setup uses Node 26, the current LTS. The Expo steps were first dry-run tested on Node 24, which is the fallback if something breaks.

```bash
node -v                                  # old system version
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.8/install.sh | bash
source ~/.nvm/nvm.sh
command -v nvm                           # must print: nvm
nvm install 26
nvm alias default 26
node -v                                  # must be v26.x
npm -v
```

Open a new terminal tab and check that Node 26 is still the one in use:

```bash
node -v
npm -v
which node
```

Expected: `node -v` prints v26.x, `npm -v` prints 11.x, and `which node` prints a path inside `~/.nvm/versions/node/`.


### Troubleshooting: the new tab still uses the apt Node

If `which node` prints `/usr/bin/node` and `node -v` shows v18.x, nvm is not loaded in new terminals. This happens when your home folder has no `~/.bashrc` or `~/.profile`, so the nvm installer has nowhere to write. Create the user with `adduser` (it copies the defaults), or copy them yourself and add the two nvm lines:

```bash
cp /etc/skel/.bashrc /etc/skel/.profile ~/
echo 'export NVM_DIR="$HOME/.nvm"' >> ~/.bashrc
echo '[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"' >> ~/.bashrc
```

Open another new tab and run the three checks again.

## 2. Install Claude Code

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Open a new terminal, then:

```bash
claude --version
claude doctor
```

If you get "command not found", `~/.local/bin` is not on your PATH yet:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc
claude --version
```

Then run `claude` and log in from the browser.

## 3. Global rules (CLAUDE.md)

Copy [global-CLAUDE.md](video-01-claude-code-setup-ubuntu/global-CLAUDE.md) to `~/.claude/CLAUDE.md`:

```bash
mkdir -p ~/.claude
cp video-01-claude-code-setup-ubuntu/global-CLAUDE.md ~/.claude/CLAUDE.md
```

Check inside Claude Code with `/memory`. It lists the CLAUDE.md files it loaded.

## 4. Permissions (settings.json)

[settings.json](video-01-claude-code-setup-ubuntu/settings.json) holds the permissions and the hook from step 6. After your first login this file already exists and holds only `{ "theme": "dark" }` (your theme). The version in this repo keeps that line.

```bash
cp video-01-claude-code-setup-ubuntu/settings.json ~/.claude/settings.json
```

If your theme is not dark, change the `theme` value after copying. If the file has other settings you want to keep, merge by hand instead of overwriting it.

Check with `/status` (the "Setting sources" line lists User settings) and `claude doctor`.

## 5. Skills

A skill is a saved prompt with a name. This one creates a new Expo app: `/new-rn-app my-app`.

```bash
mkdir -p ~/.claude/skills/new-rn-app
cp video-01-claude-code-setup-ubuntu/skills/new-rn-app/SKILL.md ~/.claude/skills/new-rn-app/SKILL.md
```

Check with `/skills`. If it is missing, run `/reload-skills`.

## 6. Hooks

After every Edit or Write, this hook formats the edited file with prettier, but only if the project already has prettier. It needs `jq` (installed in step 0).

```bash
mkdir -p ~/.claude/hooks
cp video-01-claude-code-setup-ubuntu/hooks/format.sh ~/.claude/hooks/format.sh
chmod +x ~/.claude/hooks/format.sh
```

The hook is already registered in the `settings.json` from step 4. Check with `/hooks`: PostToolUse with the `Edit|Write` matcher must be listed.

Try it: in a project that has prettier, ask Claude: `Rewrite App.tsx so the component is on as few lines as possible. Ugly formatting is fine.` The file is rewritten ugly, then the hook formats it. The hook only fires on the Edit and Write tools. If Claude formats a file through Bash (for example by running prettier itself), the hook does not run. That is why the global `CLAUDE.md` has a rule: use Edit and Write, do not format by hand. The rule asks, the hook makes sure. If nothing happens: check `/hooks`, restart `claude` after changing `settings.json`, and check that prettier and `jq` are installed.

Optional: to stop Claude from running prettier by hand, add `"Bash(npx prettier:*)"` and `"Bash(prettier:*)"` to the `deny` list in `settings.json`. TO VERIFY the exact syntax with `/permissions`.

TO VERIFY: that `$HOME` is expanded in the hook command. If the script is not found, replace `$HOME` with your full home path in `settings.json`.

## Files in this folder

| File | Goes to |
|---|---|
| `global-CLAUDE.md` | `~/.claude/CLAUDE.md` |
| `settings.json` | `~/.claude/settings.json` |
| `skills/new-rn-app/SKILL.md` | `~/.claude/skills/new-rn-app/SKILL.md` |
| `hooks/format.sh` | `~/.claude/hooks/format.sh` |

# Video 2: environment setup for the Wordle build (TO VERIFY)

These steps are the first part of video 2. They were moved out of video 1 and are NOT tested end to end yet. Treat every step as TO VERIFY until this note is removed. Node 26 and Claude Code come from video 1.

## 1. Java 17 with SDKMAN (TO VERIFY)

React Native recommends JDK 17.

SDKMAN needs zip and unzip:

```bash
sudo apt install -y zip unzip
curl -s "https://get.sdkman.io" | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk version
sdk list java                        # pick a 17.x Temurin identifier, for example 17.0.x-tem
sdk install java 17.0.x-tem          # replace with the exact identifier from the list
sdk default java 17.0.x-tem          # make it the default in every new terminal
sdk current java
java -version
```

## 2. Android Studio and the emulator (TO VERIFY)

This chapter is not tested end to end yet. Treat every step as TO VERIFY until this note is removed.

1. TO VERIFY: download the Linux archive from <https://developer.android.com/studio> and unpack it:
   ```bash
   mkdir -p ~/apps
   tar -xzf ~/Downloads/android-studio-*-linux.tar.gz -C ~/apps
   ~/apps/android-studio/bin/studio.sh
   ```
2. TO VERIFY: in the first-run wizard choose "Standard" and keep the SDK path `~/Android/Sdk`.
3. TO VERIFY: in SDK Manager install Android SDK Platform 35, a Google APIs x86_64 system image, Build-Tools 36.0.0 and Command-line Tools (latest). Follow the [React Native docs](https://reactnative.dev/docs/set-up-your-environment?os=linux) if the versions changed.
4. TO VERIFY: add the environment variables:
   ```bash
   cat >> ~/.bashrc <<'EOT'
   export ANDROID_HOME=$HOME/Android/Sdk
   export PATH=$PATH:$ANDROID_HOME/emulator
   export PATH=$PATH:$ANDROID_HOME/platform-tools
   EOT
   source ~/.bashrc
   echo $ANDROID_HOME
   ```
5. TO VERIFY: check KVM (hardware acceleration):
   ```bash
   sudo apt install cpu-checker
   sudo kvm-ok
   emulator -accel-check
   ```
   If the emulator says permission denied on `/dev/kvm`: `sudo adduser $USER kvm`, then log out and in.
6. TO VERIFY: create a small emulator in Virtual Device Manager (a Phone, API 35 image), start it, then:
   ```bash
   adb version
   adb devices
   emulator -list-avds
   ```

## License

MIT. See [LICENSE](LICENSE).
