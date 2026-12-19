#!/usr/bin/env bash
# Install Sublime Text stable for amd64.
# First download the .deb named on https://www.sublimetext.com/download.
# If that file cannot be fetched or its signature does not match, add
# Sublime's apt key and stable repo, then install sublime-text from apt.
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

download_page='https://www.sublimetext.com/download'
file_base='https://download.sublimetext.com'
key_url='https://download.sublimetext.com/sublimehq-pub.gpg'

work_dir=$(mktemp -d)
cleanup() {
	rm -rf "$work_dir"
}
trap cleanup EXIT

fetch() {
	local url=$1
	local dest=$2
	if command -v curl >/dev/null 2>&1; then
		curl -fL --retry 3 --retry-delay 2 -o "$dest" "$url"
	elif command -v wget >/dev/null 2>&1; then
		wget -qO "$dest" "$url"
	else
		printf 'neither curl nor wget is available\n' >&2
		return 1
	fi
}

is_deb() {
	local file=$1
	local magic
	magic=$(head -c 8 -- "$file" || true)
	[[ "$magic" == '!''<arch>'* ]]
}

install_deb() {
	sudo apt-get install -y "$1"
}

try_direct_deb() {
	local page name deb sig keyring
	page=${work_dir}/download.html
	if ! fetch "$download_page" "$page"; then
		printf 'Could not read the Sublime download page.\n' >&2
		return 1
	fi

	name=$(sed -n 's/.*\(sublime-text_build-[0-9][0-9]*_amd64\.deb\).*/\1/p' "$page" | head -n 1)
	if [[ -z "$name" ]]; then
		printf 'The download page has no amd64 .deb link.\n' >&2
		return 1
	fi

	deb=${work_dir}/${name}
	sig=${work_dir}/${name}.sig
	printf 'Downloading %s\n' "${file_base}/${name}"
	if ! fetch "${file_base}/${name}" "$deb" || ! is_deb "$deb"; then
		printf 'The direct .deb download failed.\n' >&2
		return 1
	fi
	if ! fetch "${file_base}/${name}.sig" "$sig"; then
		printf 'The .deb signature could not be downloaded.\n' >&2
		return 1
	fi

	sudo apt-get install -y gpg
	keyring=${work_dir}/sublime.gpg
	if ! fetch "$key_url" "${work_dir}/sublimehq-pub.gpg"; then
		printf 'The Sublime signing key could not be downloaded.\n' >&2
		return 1
	fi
	gpg --dearmor --output "$keyring" "${work_dir}/sublimehq-pub.gpg"
	if ! gpg --trust-model always --no-default-keyring --keyring "$keyring" --verify "$sig" "$deb"; then
		printf 'The Sublime .deb signature does not match.\n' >&2
		return 1
	fi

	install_deb "$deb"
}

install_from_repo() {
	local key=${work_dir}/sublimehq-archive.gpg
	printf 'Adding the Sublime Text stable apt repository.\n'
	sudo apt-get install -y gpg ca-certificates
	if ! command -v curl >/dev/null 2>&1 && ! command -v wget >/dev/null 2>&1; then
		sudo apt-get install -y curl
	fi
	fetch "$key_url" "${work_dir}/sublimehq-pub.gpg"
	gpg --dearmor --output "$key" "${work_dir}/sublimehq-pub.gpg"
	sudo cp "$key" /etc/apt/trusted.gpg.d/sublimehq-archive.gpg
	echo 'deb https://download.sublimetext.com/ apt/stable/' | sudo tee /etc/apt/sources.list.d/sublime-text.list >/dev/null
	sudo apt-get update
	sudo apt-get install -y sublime-text
}

if try_direct_deb; then
	printf 'Sublime Text installed from the direct .deb.\n'
else
	install_from_repo
	printf 'Sublime Text installed from the apt repository.\n'
fi
