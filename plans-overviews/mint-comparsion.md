# mint-chadwm compared with Ultimate-Linux-Mint-Cinnamon-22.2

Both trees are Erik Dubois Linux Mint installers. They are not two versions of the same script set.

| | mint-chadwm | Ultimate-Linux-Mint-Cinnamon-22.2 |
| --- | --- | --- |
| What it is | Later Nemesis “voyage of chadwm” Mint installer | Older Mint Cinnamon 22.2 recipe, with Chadwm added |
| Runner | `1-all-in-one.sh` | `0-current-selection.sh` |
| Git date in this folder | No git history | Last commit `16f8e78`, 2026-05-20, message `update` |
| Upstream | No remote in this copy. Same shape as Nemesis `voyage-of-chadwm/mint-chadwm` | `https://github.com/erikdubois/Ultimate-Linux-Mint-Cinnamon-22.2.git` |

## Which one is newer

`mint-chadwm` is the newer installer.

Ultimate’s last git commit is 2026-05-20, but those commits are `up.sh` “update” commits. The install scripts are the September 2025 Mint 22.2 set: `apt-key`, a Mint app purge, Chadwm source shipped in the repo, no OhMyChadwm, no snaps, no Kiro clones.

`mint-chadwm` is the next design: signed-by apt repos, snaps, a Flatpak client, Kvantum, Arc Dawn, fish, hblock, and Chadwm cloned from `kirodubes`. It does not purge the Mint desktop. It still clones `kirodubes/kiro-chadwm`, so it is not the later Nemesis rename that points Mint at `erikdubois/edu-chadwm`.

Checkout dates in this project (18–19 December 2026) are copy times, not authorship dates.

Status words used in the tables:

| Status | Meaning |
| --- | --- |
| yes | The default runner does this |
| no | Not in that tree |
| flag | Only if `/tmp/install-chadwm` or `/tmp/install-ohmychadwm` already exists. All-in-one never creates either file |
| extra | A script contains it, and the runner does not call that script |
| repo only | The apt repo is added. The install line is commented out |
| bare metal | Installed only when `systemd-detect-virt` reports `none` |
| if K70 | Installed only when `hwinfo` reports a Corsair K70 |

## Removed packages

| Package | mint-chadwm | Ultimate | Note |
| --- | --- | --- | --- |
| `warpinator` | no | yes | |
| `hexchat` | no | yes | |
| `transmission-gtk` | no | yes | |
| `transmission-common` | no | yes | |
| `transmission-qt` | no | yes | |
| `transmission-cli` | no | yes | |
| `mint-backgrounds-vanessa` | no | yes | |
| `mint-backgrounds-vera` | no | yes | |
| `onboard` | no | yes | |
| `onboard-common` | no | yes | |
| `thunderbird` | no | yes | |
| `gnome-calendar` | no | yes | |
| `webapp-manager` | no | yes | |
| `thingy` | no | yes | |
| `celluloid` | no | yes | |
| `rhythmbox` | no | yes | |
| `rhythmbox-data` | no | yes | |
| `hypnotix` | no | yes | |
| `sticky` | no | yes | |
| `timeshift` | no | yes | |
| `seahorse` | no | yes | |
| `gufw` | no | yes | |
| `libreoffice*` | no | yes | Purge, not a plain remove |
| `xdg-desktop-portal-gnome` | flag | no | mint-chadwm comment: slows terminals and Thunar |
| `apt clean` | no | yes | After the purge |
| `apt autoremove` | yes | yes | mint-chadwm at the end of all-in-one. Ultimate right after the removals. Chadwm script also autoremoves, behind the flag |

## Apt packages

One row per package. “yes” means the default runner installs it.

| Package | mint-chadwm | Ultimate | Note |
| --- | --- | --- | --- |
| `acpi` | no | yes | |
| `alacritty` | flag | yes | Ultimate uses PPA `ppa:aslatter/ppa` |
| `anydesk` | yes | no | `deb.anydesk.com` |
| `apt-file` | yes | no | |
| `apt-transport-https` | yes | no | Helper while adding repos |
| `arandr` | yes | yes | |
| `arc-theme` | yes | no | |
| `autorandr` | no | yes | |
| `bat` | yes | no | A local `bat_0.24.0_amd64.deb` is also in mint-chadwm and is never installed |
| `brave-browser` | yes | repo only | mint-chadwm also installs the `brave` snap |
| `btop` | yes | no | |
| `build-essential` | flag | yes | |
| `catfish` | yes | yes | |
| `chromium` | yes | yes | mint-chadwm installs it twice: Ubuntu archive, then PPA `ppa:xtradeb/apps` |
| `ckb-next` | if K70 | no | |
| `code` | yes | repo only | mint-chadwm also installs the `code` snap. Microsoft VS Code repo |
| `cubic` | extra | no | `install-cubic.sh`, PPA `ppa:cubic-wizard/release` |
| `curl` | yes | no | Ultimate’s repo script calls `curl` and does not install it |
| `dconf-editor` | yes | yes | |
| `debhelper` | extra | no | mintstick build dependencies |
| `dex` | yes | no | |
| `duf` | yes | yes | |
| `fastfetch` | yes | no | PPA `ppa:zhangsongcui3371/fastfetch` |
| `feh` | yes | yes | |
| `file-roller` | yes | no | |
| `filezilla` | yes | no | |
| `firefox` | yes | no | `packages.mozilla.org` |
| `fish` | yes | no | Then rewrites `/bin/bash` to `/usr/bin/fish` in `/etc/passwd` |
| `flameshot` | yes | yes | |
| `flatpak` | yes | no | Client only. No Flatpak app |
| `font-manager` | yes | yes | Font utility, not a font |
| `fonts-font-awesome` | flag | no | |
| `fonts-hack` | yes | no | |
| `fonts-noto` | yes | no | |
| `fonts-roboto` | yes | no | |
| `galculator` | yes | no | |
| `gdm-settings` | yes | no | |
| `gettext` | extra | no | mintstick build dependency |
| `gimp` | yes | yes | |
| `git` | no | yes | mint-chadwm clones with git and never installs the `git` package |
| `gnome-bluetooth` | yes | no | |
| `gnome-shell-extension-manager` | yes | no | |
| `gnome-software` | yes | no | |
| `gnome-software-plugin-flatpak` | yes | no | |
| `gnome-software-plugin-snap` | yes | no | |
| `gnome-tweaks` | yes | no | |
| `gnome-weather` | yes | no | |
| `google-chrome-stable` | no | repo only | |
| `gpg` | yes | no | Helper while adding repos |
| `grub2-theme-mint` | no | yes | |
| `hardinfo` | yes | no | |
| `hw-probe` | yes | yes | mint-chadwm installs it again in the Corsair check if `/usr/bin/hw-probe` is missing |
| `hwinfo` | no | yes | |
| `i3lock-fancy` | yes | no | |
| `inkscape` | yes | yes | |
| `libfontconfig1-dev` | no | yes | Chadwm build dependency |
| `libfreetype6-dev` | no | yes | Chadwm build dependency |
| `libimlib2-dev` | flag | yes | |
| `libx11-dev` | flag | yes | |
| `libxft-dev` | flag | yes | |
| `libxinerama-dev` | flag | yes | |
| `linux-xanmod-x64v3` | extra | no | `install-xanmod.sh` |
| `lolcat` | yes | yes | |
| `lollypop` | yes | no | |
| `lxappearance` | yes | yes | |
| `meld` | yes | yes | |
| `most` | yes | yes | |
| `neofetch` | yes | no | |
| `nitrogen` | yes | yes | |
| `nomacs` | yes | yes | |
| `numlockx` | yes | yes | |
| `obs-studio` | yes | yes | |
| `opera-stable` | yes | no | mint-chadwm also installs the `opera` snap |
| `pavucontrol` | yes | yes | |
| `picom` | flag | yes | |
| `playerctl` | flag | no | |
| `policykit-1-gnome` | flag | no | |
| `pulsemixer` | flag | no | |
| `pylint` | yes | no | |
| `qbittorrent` | yes | yes | |
| `qemu-system` | extra | no | `install-qemu-virt-manager.sh` |
| `qt5-style-kvantum` | yes | no | |
| `qt5-style-kvantum-themes` | yes | no | Ships KvArcDark |
| `ripgrep` | yes | yes | |
| `rofi` | flag | yes | |
| `rxvt-unicode` | no | yes | |
| `samba` | no | extra | `8-install-samba.sh` is commented out of the runner. The script says it is not working |
| `scrot` | yes | no | |
| `silversearcher-ag` | no | yes | |
| `simplescreenrecorder` | no | yes | |
| `snapd` | yes | no | After deleting `/etc/apt/preferences.d/nosnap.pref` when that file exists |
| `software-properties-common` | yes | no | Ultimate calls `add-apt-repository` and does not install this package |
| `speedtest-cli` | yes | no | |
| `spotify-client` | yes | yes | Ultimate asks for it before the Spotify repo exists, then installs it again after adding the repo |
| `sublime-text` | yes | yes | mint-chadwm adds the Sublime repo first. Ultimate never adds a Sublime repo |
| `suckless-tools` | flag | yes | dmenu |
| `sxhkd` | flag | yes | |
| `system-config-printer` | yes | no | |
| `telegram-desktop` | no | yes | The snap of the same name is commented out in mint-chadwm |
| `thunar` | yes | yes | |
| `thunar-archive-plugin` | yes | yes | |
| `thunar-volman` | flag | no | |
| `ubuntu-restricted-extras` | yes | no | Pulls `ttf-mscorefonts-installer` |
| `variety` | yes | yes | |
| `virt-manager` | extra | no | |
| `virtualbox` | bare metal | yes | |
| `vivaldi-stable` | yes | repo only | mint-chadwm also installs the `vivaldi` snap |
| `vlc` | yes | yes | |
| `wget` | yes | no | Ultimate’s scripts call `wget` and do not install it |
| `xfce4-screenshooter` | yes | no | |
| `xfce4-taskmanager` | no | yes | |
| `xfce4-terminal` | no | yes | |
| `zsh` | no | extra | `install-zsh-v1.sh` |
| `zsh-autosuggestions` | no | extra | |
| `zsh-syntax-highlighting` | no | extra | |

## Snaps

Ultimate has no snap install and does not touch `nosnap.pref`.

| Snap | mint-chadwm | Ultimate | Note |
| --- | --- | --- | --- |
| `brave` | yes | no | Also installed as the `brave-browser` deb |
| `code` | yes | no | Also installed as the `code` deb |
| `opera` | yes | no | Also installed as `opera-stable` |
| `vivaldi` | yes | no | Also installed as `vivaldi-stable` |
| `colorwall` | no | no | Commented out in mint-chadwm |
| `discord` | no | no | Commented out in mint-chadwm. Discord apt block there is also commented |
| `gitkraken` | no | no | Commented out in mint-chadwm |
| `spotify` | no | no | Commented out. Both trees install `spotify-client` from apt instead |
| `telegram-desktop` | no | no | Snap commented out. Ultimate installs the apt package of this name |

All four installed snaps use `snap install --classic`.

## Flatpak

| What | mint-chadwm | Ultimate |
| --- | --- | --- |
| `flatpak` package | yes | no |
| `gnome-software-plugin-flatpak` | yes | no |
| Any `flatpak install` of an app | no | no |

## `.deb` files

| What | mint-chadwm | Ultimate |
| --- | --- | --- |
| Download a `.deb` by URL and `dpkg -i` it | no | no |
| `packages/bat_0.24.0_amd64.deb` | Present, never installed | no |
| `packages/mintstick_1.6.2_all.deb` | Present, never installed | no |
| Build mintstick with `dpkg-buildpackage`, then `apt install` the new `.deb` | extra (`build-install-mintstick.sh`) | no |
| `deb/` folder | no | Readme plus four website `.desktop` links: Discord, GitFiend, Insync, Pacstall. No `.deb` inside |
| `install-apps-local.sh` | Prints “Nothing to do” | no such script |

Vendor apt installs (Brave, VS Code, Spotify, and the rest) still download `.deb` files through apt after a repo is added. Neither tree fetches those files itself.

## Built from source, and git copies

| What | mint-chadwm | Ultimate |
| --- | --- | --- |
| Chadwm source | Clone `kirodubes/kiro-chadwm`, then overlay local `chadwm/` | Already in the repo at `arco-chadwm/chadwm` |
| Chadwm build | `sudo make install` in `~/.config/chadwm/chadwm`. No `.deb` | `make` then `sudo make install`. Binary: `/usr/local/bin/chadwm` |
| When Chadwm builds | flag | Every run of the selection script |
| OhMyChadwm | Clone `erikdubois/ohmychadwm` when its flag exists, then `sudo make install` | no |
| Session file | `exec-chadwm` and `chadwm.desktop` copied from the kiro repo | Asks for a username. `Exec=` is `~/.config/arco-chadwm/scripts/run.sh`, which still calls `/home/erik/.screenlayout/erik.sh` |
| hblock | yes. `hectorm/hblock`, `sudo make install`, then `hblock` | no |
| spark | yes. Curl `holman/spark` to `/usr/local/bin/spark` | no |
| Oh My Zsh | no | extra. `install-zsh-v1.sh` pipes the installer into `sh` |
| Surfn icons | Clone `erikdubois/Surfn`, copy `surfn-icons/*` | Same clone and the same stale path |
| Candy / neo-candy icons | `erikdubois/neo-candy-icons` | `arcolinux/a-candy-beauty-icon-theme` |
| Sardi icons | no | yes. SourceForge latest archive, unzipped into `~/.icons` |
| edu-surfn-numixs-blue | no | Clone attempted. That GitHub URL is 404 now |
| Arc Dawn GTK | `kirodubes/kiro-arc-dawn` into `~/.themes` | no |
| Powermenu | `kirodubes/kiro-powermenu`, behind the Chadwm flag | Bundled under `arco-chadwm/powermenu/`, copied with the config. Not applied |
| archlinux-logout | `kirodubes/archlinux-logout` behind the flag, then `erikdubois/archlinux-logout` from `personal-configs.sh` | no |
| Variety config | `kirodubes/kiro-variety-config` | Local `personal/variety/` copied by script 900 |
| Dotfiles | `kirodubes/kiro-dot-files` | Local `personal/bash/bashrc` and Thunar `uca.xml` only |

Current `erikdubois/Surfn` keeps the theme at `usr/share/icons/Surfn`. Both scripts copy `surfn-icons/*`, which that repo no longer has.

## Themes

| Theme | mint-chadwm | Ultimate |
| --- | --- | --- |
| Icon: selected | `neo-candy-icons` | none selected |
| Icon: candy set | `al-beautyline`, `al-candy-icons`, `neo-candy-icons`, `or-beautyline`, `or-beautyline-garuda`, `or-candy-icons` | `a-candy-beauty-icon-theme`, `al-beautyline`, `al-candy-icons` |
| Icon: Surfn | Copy path is stale | Copy path is stale |
| Icon: Sardi | no | SourceForge pack, unzipped as-is |
| Icon: edu-surfn-numixs-blue | no | Clone URL is dead |
| GTK: installed | apt `arc-theme`, plus Arc-Dawn, Arc-Dawn-Dark, Arc-Dawn-Darker | none. Empty `~/.themes` only |
| GTK: selected | Arc-Dawn-Dark | none |
| Rofi theme file | `Arc-Dark.rasi`. `rofi` itself is flag-only | none set by the install scripts |
| Qt engine | `qt5ct` + Kvantum | none |
| Qt: selected | KvArcDark | none |
| Cursor package | `bibata-cursor-theme` is commented out. Note says Mint already has `mint-cursor-themes` | none |
| Cursor: selected | Bibata-Modern-Ice. Replaces `/usr/share/icons/default` | none |
| GRUB theme | no | `grub2-theme-mint`. Also rewrites `GRUB_TIMEOUT=0` to `GRUB_TIMEOUT=x` |
| Chadwm color header | onedark, active. Commented: catppuccin, dracula, everforest, gruvchad, nord, prime, tokyonight, tundra | onedark, active. Commented: catppuccin, dracula, gruvchad, nord, tokyonight |
| Logout theme | archlinux-logout theme `handy` | no |
| Powermenu styles | kiro powermenu, behind the flag | Bundled set (adaptive, beach, default, forest, spark, wave, and others). Not applied |
| Shell prompt theme | Fish `lambda` and `bobthefish` scripts exist and are not run | Zsh `random`, only in the unused zsh script |

## Fonts

| Font | mint-chadwm | Ultimate | Note |
| --- | --- | --- | --- |
| `fonts-hack` | yes | no | apt |
| `fonts-noto` | yes | no | apt |
| `fonts-roboto` | yes | no | apt |
| `fonts-font-awesome` | flag | no | apt |
| Microsoft core fonts | yes | no | Via `ubuntu-restricted-extras` → `ttf-mscorefonts-installer` |
| `~/.fonts` directory | empty directory created | empty directory created | No font files copied into it |
| Font named in `config.def.h` | JetBrainsMono Nerd Font Mono | FreeSans size 13 | Neither script installs that face |
| GTK font in shipped settings | Sans 12 | none set | |

## Script order

| Step | mint-chadwm | Ultimate |
| --- | --- | --- |
| Before the list | `apt update`, `apt upgrade` | nothing |
| 1 | `install-chadwm.sh` (exits without a flag file) | `1-remove-apt-packages.sh` |
| 2 | `install-apps-install.sh` | `2-install-apt-packages.sh` (`apt upgrade` only) |
| 3 | `install-apps-local.sh` (does nothing) | `3-install-keys-add-repos-packages.sh` |
| 4 | `install-apps-ppa.sh` | `4-install-chadwm-extras.sh` |
| 5 | `install-apps-snap.sh` | `5-install-chadwm.sh` |
| 6 | `install-ckb-next.sh` | `6-install-candy-icons.sh` |
| 7 | `install-design.sh` | `7-install-sardi-surfn-icons.sh` |
| 8 | `personal-configs.sh` | `9-install-edu-icons.sh` |
| 9 | `apt autoremove` | `900-install-personal-settings-folders.sh` |
| In the tree, not called | `build-install-mintstick.sh`, `install-cubic.sh`, `install-qemu-virt-manager.sh`, `install-xanmod.sh`, five fish scripts | `8-install-samba.sh` (commented out), `install-zsh-v1.sh`, `setup.sh`, `up.sh` |

`up.sh` in Ultimate commits every change as `update` and pushes. It is a maintainer script, not an installer. Root script counts: 21 in mint-chadwm, 14 in Ultimate.

## Personal settings that are not packages

| Setting | mint-chadwm | Ultimate |
| --- | --- | --- |
| Login shell | Every `/bin/bash` in `/etc/passwd` becomes `/usr/bin/fish` | unchanged |
| `/etc/environment` | Replaced from the local `environment` file | untouched |
| Bashrc | no | Copies `personal/bash/bashrc` |
| Thunar actions | From the kiro dotfiles clone | Copies `personal/thunar/uca.xml` |
| Variety | kiro variety config | Copies `personal/variety/` |
| Home folders | `~/.bin`, `~/.fonts`, `~/.icons`, `~/.themes` | Those, plus `DATA`, `Insync`, `Projects`, and `SHARED` only if the unused samba script runs |
| GRUB | untouched | Timeout line changed, then `grub2-theme-mint` |
| hblock hosts filter | yes | no |
| VirtualBox template | On bare metal, unpacks `template.tar.gz` into `~/VirtualBox VMs` | no |
| Cursor default | Replaces `/usr/share/icons/default` | untouched |
