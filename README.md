# Homebrew Tap for Drone

Official Homebrew Cask tap for **[Drone](https://github.com/Gyoungwe/Drone)** — a local-first scientific research workbench built on the Pi coding agent.

## Install

```bash
brew tap Gyoungwe/drone
brew trust Gyoungwe/drone
brew install --cask --no-quarantine drone
```

## Upgrade

```bash
brew upgrade --cask --no-quarantine drone
```

> **Note on ad-hoc signed macOS builds**: Drone is distributed as an open-source ad-hoc signed macOS app. Passing `--no-quarantine` avoids the first-launch Gatekeeper prompt; if installed without it, run:
>
> ```bash
> xattr -cr /Applications/Drone.app
> ```

## Automation

`Casks/drone.rb` is automatically updated by `Gyoungwe/Drone`'s `.github/workflows/release.yml` (`homebrew-cask` job) on every tagged release.
