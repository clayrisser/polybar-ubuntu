# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](http://semver.org/spec/v2.0.0.html).

## [Unreleased]
### Deprecated
- **This repository is obsolete.** Polybar is in Debian and Ubuntu at the
  latest upstream release; use `apt install polybar` instead. The packaging
  here was updated so the repo is left coherent, not because it should be
  used.

### Added
- Containerized build via `make` / `scripts/build-package.sh`, replacing the
  bzr, `dh_make` and `xdotool` based flow
- `debian/watch`, `debian/gbp.conf` and `debian/upstream/metadata`

### Changed
- Upstream moved from the renamed `jaagr` namespace to
  [polybar/polybar](https://github.com/polybar/polybar)
- Updated to upstream 3.7.2 from 3.3.0
- Packaging moved from `src/debian/` to `debian/`
- Switched to `debhelper-compat (= 13)` and Standards-Version 4.7.4
- `debian/rules` uses dh's cmake buildsystem instead of invoking cmake and
  make by hand

### Fixed
- The binary package no longer declares `-dev` packages and `python-xcbgen`
  as runtime dependencies

### Removed
- The Launchpad PPA publishing flow, which has been dead for years

## [0.0.1] - 2019-03-01
### Added
- Initial release
