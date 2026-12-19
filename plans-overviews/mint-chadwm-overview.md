# mint-chadwm overview
grok --resume 01a28a89-b38b-7e70-b75a-37b4d1d2f090
Erik Dubois Mint setup (header credits `erikdubois.be`) living in `mint-chadwm/`. The entry point is `mint-chadwm/1-all-in-one.sh`. It updates the system, then runs a fixed list of scripts. Several other scripts sit in the tree and are never called by that entry point.

Nothing here was executed. This is a read of the scripts only.

## a. What it removes at the beginning

Nothing. `1-all-in-one.sh` starts with `sudo apt update -y` and `sudo apt upgrade -y`. No package purge, no Mint desktop removal, no `apt remove` before the first child script.

Removals that happen later:

- `install-apps-snap.sh` deletes `/etc/apt/preferences.d/nosnap.pref` when that file exists. That file is Mint's block on Snap. Then it installs `snapd`.
- `install-chadwm.sh`, only if it gets past its flag check (see section j), runs `sudo apt remove -y xdg-desktop-portal-gnome` and `sudo apt autoremove -y`. The comment says the portal slows terminals and Thunar.
- `personal-configs.sh` deletes `/usr/share/icons/default` and replaces it with the local `default/` cursor index. After copying `erikdubois/archlinux-logout`, it deletes `/usr/share/archlinux-betterlockscreen` and `/usr/share/applications/archlinux-betterlockscreen.desktop`.
- `1-all-in-one.sh` ends with `sudo apt autoremove -y`.

`dotfiles/fish/666-remove-oh-my-fish-and-all-folders-completely.sh` removes Oh My Fish. The all-in-one script never runs it.

## b. What it installs with apt

Third-party apt repos and PPAs are included here. They still install through apt. Snap packages are in section d. Theme packages are named again in section g. Font packages are named again in section h.

### Always reached by `1-all-in-one.sh`

From `install-apps-install.sh` (Ubuntu/Mint archive):

`apt-file`, `arandr`, `bat`, `btop`, `catfish`, `chromium`, `curl`, `dex`, `dconf-editor`, `duf`, `feh`, `file-roller`, `filezilla`, `flameshot`, `flatpak`, `font-manager`, `fonts-hack`, `fonts-noto`, `fonts-roboto`, `galculator`, `gdm-settings`, `gimp`, `gnome-bluetooth`, `gnome-shell-extension-manager`, `gnome-software`, `gnome-software-plugin-flatpak`, `gnome-software-plugin-snap`, `gnome-tweaks`, `gnome-weather`, `hardinfo`, `hw-probe`, `i3lock-fancy`, `inkscape`, `lolcat`, `lollypop`, `lxappearance`, `meld`, `most`, `neofetch`, `nitrogen`, `nomacs`, `numlockx`, `obs-studio`, `pavucontrol`, `pylint`, `qbittorrent`, `qt5-style-kvantum`, `qt5-style-kvantum-themes`, `ripgrep`, `scrot`, `speedtest-cli`, `system-config-printer`, `variety`, `vlc`, `xfce4-screenshooter`, `ubuntu-restricted-extras`.

`virtualbox` only when `systemd-detect-virt` reports `none` (bare metal). On a VM it skips VirtualBox.

From `install-apps-ppa.sh`. The script title says PPA. Most of these are vendor apt repositories. Real PPAs are fastfetch and the second Chromium.

| Package | Source the script adds |
| --- | --- |
| `sublime-text` | `download.sublimetext.com` apt repo |
| `fastfetch` | PPA `ppa:zhangsongcui3371/fastfetch` |
| `vivaldi-stable` | `repo.vivaldi.com` |
| `brave-browser` | Brave apt repo |
| `code` | Microsoft VS Code apt repo |
| `spotify-client` | Spotify apt repo |
| `firefox` | `packages.mozilla.org` |
| `chromium` | PPA `ppa:xtradeb/apps` (second Chromium, after the archive one above) |
| `anydesk` | `deb.anydesk.com` |
| `opera-stable` | `deb.opera.com` |

Discord's apt repo block in that file is commented out.

Helper packages installed along the way in that script: `curl`, `software-properties-common`, `apt-transport-https`, `wget`, `gpg`.

From `install-apps-snap.sh`: `snapd` (after deleting `nosnap.pref`).

From `install-ckb-next.sh`: `hw-probe` if `/usr/bin/hw-probe` is missing, then `ckb-next` only when `hwinfo` output contains `CORSAIR K70`.

From `install-design.sh`: `arc-theme`. The `bibata-cursor-theme` line is commented, with the note that it is already in `mint-cursor-themes`.

From `personal-configs.sh`: `fish`. It then rewrites `/etc/passwd`, replacing `/bin/bash` with `/usr/bin/fish`.

`install-apps-local.sh` prints `Nothing to do` and installs nothing.

### Only if Chadwm actually installs

`install-chadwm.sh` exits immediately unless `/tmp/install-chadwm` or `/tmp/install-ohmychadwm` exists. `1-all-in-one.sh` never creates those files. When one of them does exist, this script installs:

Build dependencies: `build-essential`, `fonts-font-awesome`, `libimlib2-dev`, `libx11-dev`, `libxft-dev`, `libxinerama-dev`.

Session apps: `alacritty`, `picom`, `playerctl`, `policykit-1-gnome`, `pulsemixer`, `rofi`, `sxhkd`, `suckless-tools` (dmenu), `thunar`, `thunar-archive-plugin`, `thunar-volman`.

### Present in the tree, not called by all-in-one

- `install-xanmod.sh` adds the XanMod apt repo and installs `linux-xanmod-x64v3`.
- `install-cubic.sh` adds `ppa:cubic-wizard/release` and installs `cubic` with `--no-install-recommends`.
- `install-qemu-virt-manager.sh` installs `qemu-system` and `virt-manager`.
- `build-install-mintstick.sh` installs `debhelper` and `gettext`, then the `.deb` it just built (section f).

## c. Flatpak

No Flatpak applications. There is no `flatpak install` anywhere.

The only Flatpak-related apt packages are `flatpak` and `gnome-software-plugin-flatpak`, both from `install-apps-install.sh`.

## d. Snaps

From `install-apps-snap.sh`, all with `--classic`:

- `brave`
- `code`
- `opera`
- `vivaldi`

Commented out in the same file, so not installed: `colorwall`, `discord`, `gitkraken`, `spotify`, `telegram-desktop`.

`brave`, `code`, `opera`, and `vivaldi` are also installed from apt repos in `install-apps-ppa.sh`. A full all-in-one run installs each of those four twice, once as a deb and once as a snap.

## e. Downloaded `.deb` files

No script downloads a `.deb` with `wget` or `curl` and installs it with `dpkg -i` or `gdebi`.

`mint-chadwm/packages/` contains two files that no script references:

- `bat_0.24.0_amd64.deb`
- `mintstick_1.6.2_all.deb`

`build-install-mintstick.sh` produces a `.deb` by building from git, then installs that local file with `sudo apt install /tmp/mintstick*.deb`. It is not part of all-in-one. Details in section f.

Vendor apt installs (Brave, VS Code, Spotify, and the rest in section b) do download `.deb` packages, but apt does that itself after the script adds the repo. The scripts never fetch those `.deb` files by URL.

## f. Built from source

Three different patterns show up.

**Compile in the home config directory and `sudo make install` (no `.deb`).** Only inside `install-chadwm.sh`, and only when the matching flag file exists:

- Chadwm: `git clone https://github.com/kirodubes/kiro-chadwm` to `/tmp/edu-chadwm`, copy its skel config to `~`, overlay the local `mint-chadwm/chadwm/` files (`config.def.h`, `run.sh`, `bar.sh`, `picom.conf`, `sxhkdrc`, `uca.xml`), then `cd ~/.config/chadwm/chadwm && sudo make install && sudo make clean`.
- OhMyChadwm: `git clone https://github.com/erikdubois/ohmychadwm` to `/tmp/ohmychadwm`, same pattern into `~/.config/ohmychadwm/chadwm`, overlays from `mint-chadwm/ohmychadwm/` (`run.sh`, `sxhkdrc`, `uca.xml`, `alacritty.toml`), then `sudo make install`.

**`make install` of a tool, no `.deb`.** `personal-configs.sh` clones `https://github.com/hectorm/hblock` to `/tmp/hblock`, runs `sudo make install`, then runs `hblock`. This is on the all-in-one path.

**Build a `.deb`, then apt-install that file.** `build-install-mintstick.sh` (not on the all-in-one path) clones `https://github.com/linuxmint/mintstick.git` to `/tmp/mintstick`, runs `dpkg-buildpackage`, then `sudo apt install /tmp/mintstick*.deb`. Build dependencies installed first: `debhelper`, `gettext`.

**Copied from a git clone, not compiled:**

| Clone | What the script does with it | Which script |
| --- | --- | --- |
| `kirodubes/kiro-powermenu` | Copies `edu-powermenu` to `/usr/local/bin` and skel `.bin` / `.config` into `$HOME` | `install-chadwm.sh` (flag required) |
| `kirodubes/archlinux-logout` | Copies binaries, share data, and `/etc/archlinux-logout.conf` | `install-chadwm.sh` (flag required) |
| `erikdubois/archlinux-logout` | Copies `etc/*` and `usr/*` over the system, then deletes betterlockscreen | `personal-configs.sh` |
| `kirodubes/kiro-variety-config` | Copies skel `.config` into `$HOME` | both of the above |
| `kirodubes/kiro-dot-files` | Copies skel `.config` and `.local` into `$HOME` | `install-apps-install.sh` |
| `erikdubois/Surfn` | Copies `surfn-icons/*` into `~/.icons` | `install-design.sh` |
| `erikdubois/neo-candy-icons` | Copies `usr/share/icons/*` into `~/.icons` | `install-design.sh` |
| `kirodubes/kiro-arc-dawn` | Copies `usr/share/themes/*` into `~/.themes` | `personal-configs.sh` |

**Single file dropped into `/usr/local/bin`, not compiled.** `personal-configs.sh` curls `https://raw.githubusercontent.com/holman/spark/master/spark` to `/usr/local/bin/spark` and marks it executable.

Fish installers under `dotfiles/fish/` are not called by all-in-one. If someone runs them by hand: `1-install-oh-my-fish.sh` curls the Oh My Fish installer into `fish`. `4-install-tide-plugin.sh` runs `sudo pacman -S fisher` and is written for Arch, not Mint.

## g. Themes

Listed only here.

### Icon themes

`install-design.sh` clones two icon repos into `~/.icons`:

- `https://github.com/erikdubois/neo-candy-icons` — the script copies everything under `usr/share/icons/`. Current upstream contents: `al-beautyline`, `al-candy-icons`, `neo-candy-icons`, `or-beautyline`, `or-beautyline-garuda`, `or-candy-icons`.
- `https://github.com/erikdubois/Surfn` — the script copies `surfn-icons/*`. Current upstream master has the theme at `usr/share/icons/Surfn` and has no `surfn-icons` directory, so that copy does not match the repo layout as it is now.

The GTK settings that actually get applied select **neo-candy-icons**:

- `dotfiles/gtk-3.0/settings.ini` (`gtk-icon-theme-name`)
- `.gtkrc-2.0` (`gtk-icon-theme-name`)

`personal-configs.sh` copies `dotfiles/*` to `~/.config` and copies `.gtkrc-2.0` to `~/.gtkrc-2.0`. That gtkrc still has `include "/home/erik/.gtkrc-2.0.mine"`.

### GTK themes

- Apt package `arc-theme` from `install-design.sh` (the distro Arc / Arc-Dark / Arc-Darker set).
- `personal-configs.sh` clones `https://github.com/kirodubes/kiro-arc-dawn` and copies every theme under `usr/share/themes/` into `~/.themes`. Current upstream: **Arc-Dawn**, **Arc-Dawn-Dark**, **Arc-Dawn-Darker**.

The selected GTK theme is **Arc-Dawn-Dark**:

- `dotfiles/gtk-3.0/settings.ini`
- `.gtkrc-2.0`
- `environment`, copied to `/etc/environment` as `GTK_THEME=Arc-Dawn-Dark`

Rofi is pointed at `/usr/share/rofi/themes/Arc-Dark.rasi` in `dotfiles/rofi/config.rasi`. That file comes with the `rofi` package. `rofi` itself is only apt-installed inside `install-chadwm.sh`, behind the flag check.

Logout dialog theme is separate from GTK: `archlinux-logout.conf` sets `theme=handy`. Those theme files come from the archlinux-logout git copies, not from a theme package.

### Qt themes

Apt packages from `install-apps-install.sh`: `qt5-style-kvantum` and `qt5-style-kvantum-themes`.

Config copied by `personal-configs.sh`:

- `/etc/environment`: `QT_QPA_PLATFORMTHEME=qt5ct` and `QT_STYLE_OVERRIDE=kvantum`
- `dotfiles/qt5ct/qt5ct.conf`: `style=kvantum-dark`, color scheme `/usr/share/qt5ct/colors/airy.conf`
- `dotfiles/Kvantum/kvantum.kvconfig`: `theme=KvArcDark`

**KvArcDark** is the Kvantum theme the config turns on. The `qt5-style-kvantum-themes` package is what ships that theme, along with the rest of the Kvantum theme collection in that package.

### Cursor themes

No cursor theme package is installed. `install-design.sh` has `bibata-cursor-theme` commented out, with the note that it is already in Mint's `mint-cursor-themes`.

What the scripts do set:

- `default/index.theme` contains `Inherits=Bibata-Modern-Ice`. `personal-configs.sh` copies that directory to `~/.icons/default` and, after deleting `/usr/share/icons/default`, to `/usr/share/icons/default`.
- `dotfiles/gtk-3.0/settings.ini` and `.gtkrc-2.0` set `gtk-cursor-theme-name` to **Bibata-Modern-Ice**.

### Chadwm color header (not a desktop theme)

`chadwm/config.def.h` includes `themes/onedark.h`. The other headers in that file (`catppuccin`, `dracula`, `everforest`, `gruvchad`, `nord`, `prime`, `tokyonight`, `tundra`) are commented out. `chadwm/bar.sh` sources `bar_themes/onedark`. Those files arrive with the `kiro-chadwm` clone. They are not installed by the theme scripts above.

Fish prompt themes (`lambda`, `bobthefish` via Oh My Fish) live only in `dotfiles/fish/2-install-themes.sh`. All-in-one does not run that script.

## h. Fonts

Installed from apt, by package name:

| Package | Script | When |
| --- | --- | --- |
| `fonts-hack` | `install-apps-install.sh` | all-in-one |
| `fonts-noto` | `install-apps-install.sh` | all-in-one |
| `fonts-roboto` | `install-apps-install.sh` | all-in-one |
| `fonts-font-awesome` | `install-chadwm.sh` | only if a Chadwm flag file exists |

`ubuntu-restricted-extras` (also `install-apps-install.sh`) is the metapackage whose dependencies include `ttf-mscorefonts-installer`. That installer downloads the Microsoft core fonts (Arial, Times New Roman, Courier New, and the rest of that set) during package setup. The script never names those font files itself.

`font-manager` is a font utility, not a font.

`install-design.sh` creates `~/.fonts` and leaves it empty. No font files are copied into it.

`chadwm/config.def.h` asks for **JetBrainsMono Nerd Font Mono**. No script installs that font. `config.fish` sets `theme_nerd_fonts` and defines an `update-fc` alias (`fc-cache`). It does not install a font either.

GTK font name in the shipped settings is the generic `Sans 12`, not one of the packages above.

## i. Scripts, count, and order

There are **21** shell scripts.

`1-all-in-one.sh` runs these, in this order, after `apt update` and `apt upgrade`, and before a final `apt autoremove`:

1. `install-chadwm.sh`
2. `install-apps-install.sh`
3. `install-apps-local.sh`
4. `install-apps-ppa.sh`
5. `install-apps-snap.sh`
6. `install-ckb-next.sh`
7. `install-design.sh`
8. `personal-configs.sh`

In the tree, not called by all-in-one:

- `build-install-mintstick.sh`
- `install-cubic.sh`
- `install-qemu-virt-manager.sh`
- `install-xanmod.sh`

Runtime scripts, copied into the user config when the matching install runs. They are not installers:

- `chadwm/run.sh`
- `chadwm/bar.sh`
- `ohmychadwm/run.sh`

Fish scripts. `personal-configs.sh` copies `dotfiles/*` into `~/.config`, so these land on disk. Nothing in all-in-one executes them. Their own numbering, if run by hand:

1. `dotfiles/fish/1-install-oh-my-fish.sh`
2. `dotfiles/fish/2-install-themes.sh` (`omf install lambda`, `omf install bobthefish`)
3. `dotfiles/fish/3-install-plugins.sh` (git, fzf, colored-man-pages, pj)
4. `dotfiles/fish/4-install-tide-plugin.sh` (fisher + tide; uses `pacman`)
5. `dotfiles/fish/666-remove-oh-my-fish-and-all-folders-completely.sh`

`config.fish` at the repo root and `dotfiles/fish/config.fish` are fish config, not install scripts. The copy that reaches `~/.config` is the one under `dotfiles/fish/`.

## j. How Chadwm is installed, and from where

`install-chadwm.sh` is the installer. It refuses to do anything unless at least one of these empty flag files already exists:

- `/tmp/install-chadwm` — build Chadwm
- `/tmp/install-ohmychadwm` — build OhMyChadwm

`1-all-in-one.sh` calls `./install-chadwm.sh` and never creates either file. On a plain all-in-one run the script prints that neither will be installed and exits 0. Apt dependencies, the git clones, and `make install` all sit behind that check.

When `/tmp/install-chadwm` is present:

1. Apt-install the build dependencies and the session apps (section b).
2. Clone `https://github.com/kirodubes/kiro-chadwm` to `/tmp/edu-chadwm`.
3. Copy `exec-chadwm` to `/usr/bin` and `chadwm.desktop` to `/usr/share/xsessions`. Copy the repo's `/etc/skel/.bin` and `/etc/skel/.config` into the home directory. That is the upstream config, including the Chadwm source tree under `~/.config/chadwm/chadwm`.
4. Overwrite pieces of that config with the copies in this repo's `mint-chadwm/chadwm/` directory.
5. `cd ~/.config/chadwm/chadwm && sudo make install && sudo make clean`. That compiles the window manager from that source tree and installs the binary. It does not build a `.deb`.

OhMyChadwm is the same shape from `https://github.com/erikdubois/ohmychadwm`, session files `exec-ohmychadwm` and `ohmychadwm.desktop`, local overlays from `mint-chadwm/ohmychadwm/`, build directory `~/.config/ohmychadwm/chadwm`.

If either flag is set, the same script also clones `kirodubes/kiro-powermenu`, `kirodubes/archlinux-logout`, and `kirodubes/kiro-variety-config` and copies them into place (section f). `personal-configs.sh` later clones `erikdubois/archlinux-logout` again and copies that tree over `/etc` and `/usr`.
