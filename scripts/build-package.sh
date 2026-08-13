#!/bin/sh
# Build the polybar Debian source or binary package inside a container.
#
# Usage (via the root Makefile):
#   docker run --rm \
#     -v <repo>:/repo:ro \
#     -v <repo>/dist:/out \
#     ubuntu:26.04 sh /repo/scripts/build-package.sh <upstream-version> [source|binary]
#
# Uses upstream's release tarball rather than the GitHub tag archive, because
# only the release tarball bundles the git submodules (xpp, i3ipcpp, ...).
# Build dependencies are resolved from debian/control with `apt-get build-dep`
# so this script never has to repeat the dependency list.
set -e

version="$1"
mode="${2:-binary}"
[ -n "$version" ] || {
	echo "usage: build-package.sh <upstream-version> [source|binary]" >&2
	exit 1
}

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends \
	build-essential ca-certificates curl devscripts dpkg-dev fakeroot

mkdir -p /build
cd /build
# Reuse an already-downloaded tarball from the output directory so repeat
# builds neither re-download nor fail when GitHub's asset host is unhappy.
if [ -f "/out/polybar_${version}.orig.tar.gz" ]; then
	cp "/out/polybar_${version}.orig.tar.gz" .
else
	curl -fsSL --retry 5 --retry-all-errors -o "polybar_${version}.orig.tar.gz" \
		"https://github.com/polybar/polybar/releases/download/${version}/polybar-${version}.tar.gz"
fi
tar -xzf "polybar_${version}.orig.tar.gz"
cd "polybar-${version}"
cp -r /repo/debian .

apt-get build-dep -y ./

if [ "$mode" = source ]; then
	dpkg-buildpackage -S -us -uc -d
else
	dpkg-buildpackage -b -us -uc -d
fi

cd /build
for f in polybar[-_]*; do
	[ -f "$f" ] && cp "$f" /out/
done
ls -la /out
