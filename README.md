# mint-boki

Personal Linux Mint setup. `./mint-choices.sh` removes a short package list, then installs the packages, fonts, Flatpak, icons, and the other choices in `mint-choices/`.

```bash
./mint-choices.sh
```

That script changes the machine it runs on. It does not install snaps and it does not remove Mint's snap block.

Git remote: `git@github.com:bojanstrkovski-21/mint-boki.git`, branch `main`.

```bash
./set-git-cred.sh
./push.sh
```

`set-git-cred.sh` sets the global Git name and email. `push.sh` pulls, commits, and pushes the current branch. On a new empty repo, commit first and use `git push -u origin main` instead of `push.sh`.

## Credits

The package lists and Chadwm setup started from Erik Dubois's Linux Mint scripts.

- https://github.com/erikdubois/Ultimate-Linux-Mint-Cinnamon-22.2
- https://github.com/erikdubois/arcolinux-nemesis
- https://erikdubois.be
