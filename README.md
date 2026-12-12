# Claude Code Videos

Code and files from my YouTube channel, where I build small, useful apps with Claude Code, on camera.

Everything here is open source (MIT). Take it and make it yours.

## Videos

| Folder | Video |
|---|---|
| [video-01-claude-code-setup-ubuntu](video-01-claude-code-setup-ubuntu/) | My Claude Code setup on Ubuntu (Node, Java, global rules, a skill, a hook, Android Studio) |

Each video has its own folder. More will be added as the channel grows.

---

# Video 1: Claude Code setup on Ubuntu

Ubuntu 20.04 or newer, 4 GB RAM or more. Claude Code needs a paid Claude plan (Pro, Max, Team or Enterprise) or a Console (API) account. The free claude.ai plan does not include it.

Run the steps in order, in the same terminal. Everything here was checked against the official docs on 2026-12-11. Check the versions again before you copy them.

## 0. Tools the installers need

```bash
sudo apt update
sudo apt install -y curl zip unzip jq
```

## 1. Node 24 with nvm

The system Node of a fresh Ubuntu is too old (18.x). Expo needs Node 22.13 or newer. This setup was tested on Node 24.

```bash
node -v                                  # old system version
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.8/install.sh | bash
source ~/.nvm/nvm.sh
command -v nvm                           # must print: nvm
nvm install 24
nvm alias default 24
node -v                                  # must be v24.3 or newer
npm -v
```

Open a new terminal and check that `node -v` still shows the same version.

## 2. Java 17 with SDKMAN

React Native recommends JDK 17.

```bash
curl -s "https://get.sdkman.io" | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk version
sdk list java                        # pick a 17.x Temurin identifier, for example 17.0.x-tem
sdk install java 17.0.x-tem          # replace with the exact identifier from the list
sdk default java 17.0.x-tem          # make it the default in every new terminal
sdk current java
java -version
```

## 3. Install Claude Code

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

## 4. Global rules (CLAUDE.md)

Copy [global-CLAUDE.md](video-01-claude-code-setup-ubuntu/global-CLAUDE.md) to `~/.claude/CLAUDE.md`:

```bash
mkdir -p ~/.claude
cp video-01-claude-code-setup-ubuntu/global-CLAUDE.md ~/.claude/CLAUDE.md
```

Check inside Claude Code with `/memory`. It lists the CLAUDE.md files it loaded.

## 5. Global settings (settings.json)

[settings.json](video-01-claude-code-setup-ubuntu/settings.json) holds the permissions and the hook from step 7. On a fresh user this file does not exist yet.

```bash
cp video-01-claude-code-setup-ubuntu/settings.json ~/.claude/settings.json
```

If you already have a `~/.claude/settings.json`, merge by hand instead of overwriting it.

Check with `/status` (the "Setting sources" line lists User settings) and `claude doctor`.

## 6. A global skill

A skill is a saved prompt with a name. This one creates a new Expo app: `/new-rn-app my-app`.

```bash
mkdir -p ~/.claude/skills/new-rn-app
cp video-01-claude-code-setup-ubuntu/skills/new-rn-app/SKILL.md ~/.claude/skills/new-rn-app/SKILL.md
```

Check with `/skills`. If it is missing, run `/reload-skills`.

## 7. A hook

After every Edit or Write, this hook formats the edited file with prettier, but only if the project already has prettier. It needs `jq` (installed in step 0).

```bash
mkdir -p ~/.claude/hooks
cp video-01-claude-code-setup-ubuntu/hooks/format.sh ~/.claude/hooks/format.sh
chmod +x ~/.claude/hooks/format.sh
```

The hook is already registered in the `settings.json` from step 5. Check with `/hooks`: PostToolUse with the `Edit|Write` matcher must be listed.

TO VERIFY: that `$HOME` is expanded in the hook command. If the script is not found, replace `$HOME` with your full home path in `settings.json`.

## 8. Android Studio and the emulator (TO VERIFY)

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

## Files in this folder

| File | Goes to |
|---|---|
| `global-CLAUDE.md` | `~/.claude/CLAUDE.md` |
| `settings.json` | `~/.claude/settings.json` |
| `skills/new-rn-app/SKILL.md` | `~/.claude/skills/new-rn-app/SKILL.md` |
| `hooks/format.sh` | `~/.claude/hooks/format.sh` |

## License

MIT. See [LICENSE](LICENSE).
