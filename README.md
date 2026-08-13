# polybar-ubuntu

> Debian/Ubuntu packaging for [polybar](https://github.com/polybar/polybar)

![](assets/polybar-ubuntu.png)

## This repository is obsolete — install polybar from your distribution

Polybar has been in the Debian and Ubuntu archives for years, at the **latest
upstream release**. There is nothing left for this overlay to add.

```sh
sudo apt install polybar
```

Verified 2026-08-12 in containers with `apt-cache policy polybar`:

| distro | archive version | component |
| --- | --- | --- |
| Ubuntu 24.04 LTS (noble) | 3.7.1-1build3 | universe |
| Ubuntu 26.04 LTS (resolute) | **3.7.2**-2build1 | universe |
| Debian 13 (trixie) | **3.7.2**-1 | main |
| Debian unstable (sid) | **3.7.2**-2+b2 | main |

Upstream's newest release is **3.7.2** (2024-08-17). Debian and current Ubuntu
ship exactly that, and Debian maintains it on
[Salsa](https://salsa.debian.org/debian/polybar) with two patches this overlay
never carried.

For comparison, this repository was pinned to **3.3.0** from the `jaagr/polybar`
namespace, which was renamed years ago, and its build flow (bzr, an interactive
`dh_make` driven by `xdotool`, `dput` to a Launchpad PPA) stopped working long
before that.

**Recommendation: archive this repository.** The packaging here has been brought
up to date and verified so that the repo is left in a coherent state rather than
a broken one, but there is no reason to install from it instead of from apt.

## If you still want to build it

Everything builds inside a container; the only thing needed on the host is
Docker.

```sh
make          # binary package (.deb) into dist/
make source   # source package (.dsc, .debian.tar.xz) into dist/
make lint     # source package + lintian
make clean    # remove dist/
```

The build image defaults to `ubuntu:26.04` and is overridable:

```sh
make BUILD_IMAGE=ubuntu:24.04
```

`scripts/build-package.sh` fetches upstream's release tarball for the version in
the top `debian/changelog` entry — the release tarball, not the GitHub tag
archive, because only the former bundles the git submodules — resolves build
dependencies straight from `debian/control` with `apt-get build-dep`, and runs
`dpkg-buildpackage`. A tarball already sitting in `dist/` is reused rather than
re-downloaded.

`debian/patches/` carries the `<cstdint>` includes 3.7.2 needs to compile on
GCC 13 and later. Debian carries the same fix, which is a good illustration of
why maintaining this overlay is redundant work.

## License

The packaging is [MIT licensed](LICENSE). Upstream polybar is also MIT; see
`debian/copyright`.

[Jam Risser](https://codejam.ninja) © 2019
