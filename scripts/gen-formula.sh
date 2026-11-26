#!/bin/sh
# Writes Formula/kanjo.rb for one Kanjo release to stdout. <dir> holds the four
# macOS and Linux archives of that release, already checked with
# gh attestation verify, and the release's SHA256SUMS. The SHA-256 values in the
# formula are computed from the archive files, and SHA256SUMS must list the same
# values. Each archive must hold exactly one top directory, kanjo-<target>/ (the
# layout from v0.2.0 on) or kanjo-<version>-<target>/ (v0.1.0), with kanjo,
# LICENSE and NOTICE in it; Homebrew enters that directory before install runs,
# so the formula is the same for both layouts.
#
# Usage: sh scripts/gen-formula.sh <version> <dir> >Formula/kanjo.rb
#   KANJO_REPO overrides the source repository (default Kyotu-Technology/kanjo).
set -eu

[ $# -eq 2 ] || {
	echo "usage: ${0##*/} <version> <dir>" >&2
	exit 2
}
version=${1#v}
dir=$2
repo=${KANJO_REPO:-Kyotu-Technology/kanjo}

die() {
	printf '%s: %s\n' "${0##*/}" "$*" >&2
	exit 1
}

printf '%s\n' "$version" | grep -Eqx '[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.-]+)?' || die "not a version number: $version"
case "$repo" in
*[!0-9A-Za-z._/-]* | */*/* | /* | */) die "not a repository: $repo" ;;
*/*) ;;
*) die "not a repository: $repo" ;;
esac
[ -d "$dir" ] || die "directory not found: $dir"
[ -f "$dir/SHA256SUMS" ] || die "$dir/SHA256SUMS not found"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

sha256() {
	if command -v sha256sum >/dev/null 2>&1; then
		sha256sum "$1"
	else
		shasum -a 256 "$1"
	fi | awk '{ print tolower($1) }'
}

# $1 = file name; prints its SHA-256 from SHA256SUMS, which must list it exactly once.
listed() {
	awk -v f="$1" '
		$2 == f || $2 == "*" f { n++; h = tolower($1) }
		END {
			if (n != 1 || length(h) != 64 || h ~ /[^0-9a-f]/) exit 1
			print h
		}
	' "$dir/SHA256SUMS" || die "SHA256SUMS has no single valid entry for $1"
}

# $1 = target; checks the layout of its archive and prints the archive's SHA-256.
checked() {
	name="kanjo-$version-$1.tar.gz"
	archive="$dir/$name"
	[ -f "$archive" ] || die "$archive not found"
	tar -tzf "$archive" >"$tmp/$1.list" || die "cannot list $name"
	top=$(sed -n '1s|/.*||p' "$tmp/$1.list")
	case "$top" in
	"kanjo-$1" | "kanjo-$version-$1") ;;
	*) die "$name: top directory is '$top', expected kanjo-$1/ or kanjo-$version-$1/" ;;
	esac
	awk -v t="$top" '
		$0 != t && $0 != t "/" && index($0, t "/") != 1 { bad = 1 }
		$0 ~ /(^|\/)\.\.(\/|$)/ { bad = 1 }
		END { exit bad }
	' "$tmp/$1.list" || die "$name: an entry lies outside $top/"
	for f in kanjo LICENSE NOTICE; do
		grep -qxF "$top/$f" "$tmp/$1.list" || die "$name has no $top/$f"
	done
	h=$(sha256 "$archive")
	l=$(listed "$name")
	[ "$h" = "$l" ] || die "$name: SHA-256 $h differs from SHA256SUMS ($l)"
	printf '%s\n' "$h"
}

mac_arm=$(checked aarch64-apple-darwin)
mac_intel=$(checked x86_64-apple-darwin)
linux_arm=$(checked aarch64-unknown-linux-musl)
linux_intel=$(checked x86_64-unknown-linux-musl)

home="https://github.com/$repo"
base="$home/releases/download/v$version"

cat <<EOF
class Kanjo < Formula
  desc "Offline cost and limit monitor for Claude Code"
  homepage "$home"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "$base/kanjo-$version-aarch64-apple-darwin.tar.gz"
      sha256 "$mac_arm"
    end
    on_intel do
      url "$base/kanjo-$version-x86_64-apple-darwin.tar.gz"
      sha256 "$mac_intel"
    end
  end

  on_linux do
    on_arm do
      url "$base/kanjo-$version-aarch64-unknown-linux-musl.tar.gz"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$base/kanjo-$version-x86_64-unknown-linux-musl.tar.gz"
      sha256 "$linux_intel"
    end
  end

  def install
    bin.install "kanjo"
    prefix.install "LICENSE", "NOTICE"
  end

  def caveats
    <<~EOS
      Run "kanjo up" once to connect Kanjo to Claude Code and start its background service.
      After "brew upgrade kanjo", run "kanjo service install" so the service restarts on the new binary.
      Before "brew uninstall kanjo", run "kanjo uninstall" to remove the status line, the hooks and the service.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kanjo --version")
  end
end
EOF
