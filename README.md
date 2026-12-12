# gary23w/tap

## Agent Garrett

Install the [desktop application](https://gary23w.github.io/agent-garrett/) on Apple silicon or Intel Macs and on ARM64 or x86-64 Linux.

```sh
brew install --cask gary23w/tap/agent-garrett-desktop
```

On macOS 13 and newer, open **Agent Garrett** in Applications. Apple has not notarized this build and macOS may block it. On Linux, use the applications menu. The Linux cask uses Homebrew's AppImage support and needs a graphical desktop with glibc 2.35 or newer.

To launch from a terminal, install the formula instead.

```sh
brew install gary23w/tap/agent-garrett
agent-garrett
```

Quit Garrett before updating. Run `brew upgrade --cask gary23w/tap/agent-garrett-desktop` for the desktop version or `brew upgrade gary23w/tap/agent-garrett` for the formula. These two installations share the profile in `~/.local/share/garrett/data`. Open one at a time. Keep a backup before changing channels and see the [nl-veil migration guide](https://github.com/gary23w/agent-garrett#moving-from-nl-veil) for portable installations.

Hosted AI requires an active Agent Garrett plan.

## Other formulae

Homebrew formula for [f*ck_data_brokers](https://github.com/gary23w/f-ck_data_brokers).

```
brew install gary23w/tap/fuck-data-brokers
```

Then run `fuck-data-brokers`. Update with `brew upgrade fuck-data-brokers`.

A daily job points the formula at the newest release on PyPI, installs it from source, runs its test, and commits only when that passes.
