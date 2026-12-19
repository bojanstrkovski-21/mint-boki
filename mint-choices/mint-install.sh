#!/usr/bin/env bash
# mint-to-do sections II through IX.
# Package typos in the notes are corrected here:
#   build-esential -> build-essential
#   cur -> curl
#   batcat -> bat (the Mint package; the binary is batcat)
# VS Code primary URL is the stable redirect. The thank-you page is HTML, not a .deb.
# The version-pinned Microsoft pool URL from the notes is the fallback.
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

preinstall_packages=(
	alacritty
	apt-file
	apt-transport-https
	arandr
	autorandr
	build-essential
	curl
	dconf-editor
	dex
	fastfetch
	git
	python3
	wget
	xfce4-terminal
)

apt_packages=(
	acpi
	bat
	btop
	catfish
	chromium
	ckb-next
	duf
	eza
	feh
	file-roller
	fonts-font-awesome
	fonts-hack
	fonts-inter
	fonts-noto
	fonts-roboto
	ubuntu-restricted-extras
	ttf-mscorefonts-installer
	gettext
	gimp
	gpg
	grub2-theme-mint
	hardinfo
	hw-probe
	hwinfo
	inkscape
	libfontconfig1-dev
	libfreetype6-dev
	libimlib2-dev
	libx11-dev
	libxft-dev
	libxinerama-dev
	lolcat
	lollypop
	meld
	most
	numlockx
	nwg-look
	pavucontrol
	picom
	playerctl
	pylint
	qbittorrent
	ripgrep
	rofi
	rxvt-unicode
	samba
	software-properties-common
	speedtest-cli
	sublime-text
	suckless-tools
	sxhkd
	system-config-printer
	thunar
	thunar-archive-plugin
	thunar-volman
	flatpak
)

work_dir=$(mktemp -d)
cleanup() {
	rm -rf "$work_dir"
}
trap cleanup EXIT

need_command() {
	local cmd=$1
	if ! command -v "$cmd" >/dev/null 2>&1; then
		printf 'missing command: %s\n' "$cmd" >&2
		exit 1
	fi
}

is_deb() {
	local file=$1
	local magic
	magic=$(head -c 8 -- "$file" || true)
	[[ "$magic" == '!''<arch>'* ]]
}

apt_install() {
	sudo apt-get install -y "$@"
}

accept_mscorefonts_eula() {
	echo 'ttf-mscorefonts-installer msttcorefonts/accepted-mscorefonts-eula select true' |
		sudo debconf-set-selections
}

download_deb() {
	local url=$1
	local dest=$2
	curl -fL --retry 3 --retry-delay 2 -o "$dest" "$url"
	if ! is_deb "$dest"; then
		printf 'not a .deb: %s\n' "$url" >&2
		return 1
	fi
}

install_deb() {
	local file=$1
	# apt reads a local .deb as user _apt. mktemp -d is mode 0700, so _apt cannot enter it.
	sudo chmod a+rX -- "$(dirname -- "$file")" "$file"
	sudo apt-get install -y -- "$file"
}

github_json() {
	local url=$1
	curl -fsSL \
		-H 'Accept: application/vnd.github+json' \
		-H 'User-Agent: mint-choices' \
		"$url"
}

install_brave_keyring() {
	# brave-browser and brave-origin depend on brave-keyring.
	# That package is not in the Mint or Ubuntu archives.
	local packages_gz=${work_dir}/brave-Packages.gz
	local line ver file dest
	printf 'Downloading the Brave keyring...\n'
	curl -fL --retry 3 --retry-delay 2 -o "$packages_gz" \
		'https://brave-browser-apt-release.s3.brave.com/dists/stable/main/binary-amd64/Packages.gz'
	line=$(gzip -dc "$packages_gz" | awk '
		/^Package: / {pkg=$2}
		/^Version: / {ver=$2}
		/^Filename: / {file=$2}
		/^$/ {
			if (pkg=="brave-keyring" && file!="") print ver "\t" file
			pkg=ver=file=""
		}
		END {
			if (pkg=="brave-keyring" && file!="") print ver "\t" file
		}
	' | sort -V | tail -n 1)
	if [[ -z "$line" ]]; then
		printf 'could not find the brave-keyring package\n' >&2
		exit 1
	fi
	ver=${line%%$'\t'*}
	file=${line#*$'\t'}
	dest=${work_dir}/brave-keyring_${ver}.deb
	download_deb "https://brave-browser-apt-release.s3.brave.com/${file}" "$dest"
	install_deb "$dest"
}

choose_brave() {
	local releases_json browser_url origin_url browser_name origin_name choice
	install_brave_keyring
	printf 'Looking up the latest stable Brave .deb files...\n'
	releases_json=$(github_json 'https://api.github.com/repos/brave/brave-browser/releases?per_page=40')
	need_command python3
	mapfile -t brave_urls < <(
		printf '%s' "$releases_json" | python3 -c '
import json, sys
releases = json.load(sys.stdin)
browser = origin = None
for rel in releases:
    if rel.get("draft") or rel.get("prerelease"):
        continue
    for asset in rel.get("assets", []):
        name = asset["name"]
        if "beta" in name or "nightly" in name or "dev" in name:
            continue
        if name.startswith("brave-browser_") and name.endswith("_amd64.deb") and browser is None:
            browser = (name, asset["browser_download_url"])
        if name.startswith("brave-origin_") and name.endswith("_amd64.deb") and origin is None:
            origin = (name, asset["browser_download_url"])
    if browser and origin:
        break
if not browser or not origin:
    sys.exit("could not find stable brave-browser and brave-origin amd64 debs")
print(browser[0])
print(browser[1])
print(origin[0])
print(origin[1])
'
	)
	if [[ ${#brave_urls[@]} -ne 4 ]]; then
		printf 'could not find stable brave-browser and brave-origin amd64 debs\n' >&2
		exit 1
	fi
	browser_name=${brave_urls[0]}
	browser_url=${brave_urls[1]}
	origin_name=${brave_urls[2]}
	origin_url=${brave_urls[3]}

	if [[ ! -t 0 ]]; then
		printf 'Brave install needs a terminal so you can choose 1 or 2.\n' >&2
		exit 1
	fi

	printf '1) %s\n' "$browser_name"
	printf '2) %s\n' "$origin_name"
	printf 'Type 1 or 2 and press Enter: '
	read -r choice
	case "$choice" in
	1)
		download_deb "$browser_url" "${work_dir}/${browser_name}"
		install_deb "${work_dir}/${browser_name}"
		;;
	2)
		download_deb "$origin_url" "${work_dir}/${origin_name}"
		install_deb "${work_dir}/${origin_name}"
		;;
	*)
		printf 'choose 1 or 2\n' >&2
		exit 1
		;;
	esac
}

install_vscode() {
	local primary='https://update.code.visualstudio.com/latest/linux-deb-x64/stable'
	local fallback='https://packages.microsoft.com/repos/code/pool/main/c/code/code_1.151.1-1797643246_amd64.deb'
	local dest=${work_dir}/code_stable_amd64.deb
	printf 'Downloading the latest stable VS Code .deb...\n'
	if ! download_deb "$primary" "$dest"; then
		printf 'Primary VS Code URL failed. Trying the pinned fallback.\n' >&2
		download_deb "$fallback" "$dest"
	fi
	install_deb "$dest"
}

install_zed() {
	# Requested install command. This runs a remote script from zed.dev.
	curl -fL https://zed.dev/install.sh | sh
}

install_spark() {
	local bin_dir=${HOME}/.local/bin
	local spark=${bin_dir}/spark
	local path_line="export PATH=\"\$HOME/.local/bin:\$PATH\""
	mkdir -p "$bin_dir"
	curl -fsSL https://raw.githubusercontent.com/holman/spark/master/spark -o "$spark"
	chmod +x "$spark"
	if [[ ":${PATH}:" != *":${bin_dir}:"* ]]; then
		local rc
		for rc in "${HOME}/.profile" "${HOME}/.bashrc"; do
			if [[ ! -f "$rc" ]] || ! grep -Fqx "$path_line" "$rc"; then
				printf '\n%s\n' "$path_line" >>"$rc"
			fi
		done
	fi
	printf 'sparklines installed successfully please logout and log back in or restart your terminal!\n'
}

install_hblock() {
	local tag sha dest readme
	need_command python3
	tag=$(github_json 'https://api.github.com/repos/hectorm/hblock/releases/latest' |
		python3 -c 'import json,sys; print(json.load(sys.stdin)["tag_name"])')
	readme=$(curl -fsSL "https://raw.githubusercontent.com/hectorm/hblock/${tag}/README.md")
	sha=$(printf '%s\n' "$readme" | sed -n "s/.*echo '\\([0-9a-f]\\{64\\}\\).*/\\1/p" | head -n 1)
	if [[ ! "$sha" =~ ^[0-9a-f]{64}$ ]]; then
		printf 'could not read the hblock sha256 from the %s README\n' "$tag" >&2
		exit 1
	fi
	dest=${work_dir}/hblock
	curl -fsSL -o "$dest" "https://raw.githubusercontent.com/hectorm/hblock/${tag}/hblock"
	printf '%s  %s\n' "$sha" "$dest" | sha256sum -c -
	sudo mv "$dest" /usr/local/bin/hblock
	sudo chown 0:0 /usr/local/bin/hblock
	sudo chmod 755 /usr/local/bin/hblock
	if [[ ! -f /etc/hosts.bak ]]; then
		sudo cp /etc/hosts /etc/hosts.bak
	fi
	sudo hblock
}

enable_flatpak() {
	# System remote, so the terminal and Mint Software Manager can both see Flathub.
	sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
}

skip_snap() {
	printf 'Snap is not installed and Mint'\''s snap block is left as it is.\n'
}

install_icons() {
	local clone=${work_dir}/neo-candy-icons
	local dest=${HOME}/.local/share/icons
	apt_install papirus-icon-theme
	git clone --depth 1 https://github.com/erikdubois/neo-candy-icons.git "$clone"
	mkdir -p "$dest"
	cp -a "${clone}/usr/share/icons/." "$dest/"
}

skip_themes() {
	printf 'No GTK, Qt, or cursor themes were listed in mint-to-do. None are installed.\n'
}

accept_mscorefonts_eula
apt_install "${preinstall_packages[@]}"
sudo apt-get update
apt_install "${apt_packages[@]}"
# sublime-text in apt_packages is Mint's import package. Sublime's own repo is not used.
# To use that way instead, delete sublime-text from apt_packages and uncomment both lines.
# install-sublime-text.sh downloads the stable amd64 .deb first. If that fails, it adds
# https://download.sublimetext.com/ apt/stable/ and installs sublime-text from that repo.
# script_dir=$(CDPATH='' cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
# "${script_dir}/install-sublime-text.sh"
choose_brave
install_vscode
install_zed
install_spark
install_hblock
enable_flatpak
skip_snap
install_icons
skip_themes
