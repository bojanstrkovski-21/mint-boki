# linux-mint-edit

## Overview
Read and later adapt the Erik Dubois Mint Chadwm scripts into a personal Linux Mint setup. Two upstream trees are in the repo: `mint-chadwm/` and `Ultimate-Linux-Mint-Cinnamon-22.2/`. Exploration only so far. Findings are in `mint-chadwm-overview.md` and `mint-comparsion.md`.

## Stack
- **Language**: Bash
- **Framework / Tools**: apt, Snap, git clones, `make` / `dpkg-buildpackage`
- **Key dependencies**: The upstream trees named in `mint-chadwm-overview.md` (`kirodubes/kiro-chadwm`, `erikdubois/ohmychadwm`, and the other clones). Linux Mint is the target OS.

## Conventions
- Document what the existing scripts do before changing them.
- Match the layout already in `mint-chadwm/`. Do not add a parallel installer tree.

## Constraints
- Do not run `mint-chadwm` install scripts.
- Do not add scripts or build packages unless explicitly asked.
- Do not edit files marked frozen below without an explicit instruction naming that file.

## Frozen Files
- None yet.

## How to Run
```bash
# Not run from this repo. The upstream entry point, for reference only:
# cd mint-chadwm && ./1-all-in-one.sh
```

## Current State
- `mint-chadwm/` is the later Nemesis-style installer. Untouched.
- `Ultimate-Linux-Mint-Cinnamon-22.2/` is the older Mint 22.2 Cinnamon recipe. It has its own git clone of `erikdubois/Ultimate-Linux-Mint-Cinnamon-22.2`. Untouched.
- `mint-chadwm-overview.md` records the mint-chadwm install map.
- `mint-comparsion.md` compares both trees in tables. `mint-chadwm` is the newer installer.
- The project root is still not a git repository. `git init` was not run.
- Copilot prompts, `set-git-cred.sh`, and `push.sh` were not copied in.

## Next Steps
1. Decide whether to `git init` the project root.
2. Decide whether to add the `install.sh new-project` extras (`.github/` prompts, `set-git-cred.sh`, `push.sh`).
3. Decide which tree to adapt, and what to change.

## Recent Work
- 2026-12-19 — Explored `mint-chadwm/` and wrote `mint-chadwm-overview.md`. No installers were run.
- 2026-12-19 — Explored `Ultimate-Linux-Mint-Cinnamon-22.2/` and wrote `mint-comparsion.md` as side-by-side tables. No installers were run.
