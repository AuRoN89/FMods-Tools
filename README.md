# FMods Tools
A set of utilities *required* to install custom packages on your Sync 3.

# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0] - 2017-12-13
- Initial Private Release.

## [1.1] - 2020-08-31
- Removed `utserviceutility` for public release.

## [2.0] - 2021-04-08
- Installation script updated to determinate if a the previous version is installed in the system.

## [2.1] - 2021-10-19
- Updated set RW / RO scripts to support overlay_* images

## [2.2] - 2021-10-26
- Changed installation script to force files overwrite. This may fix some issues for users that downloaded random packages from other sites and installed them

## [2.3] - 2023-09-10
- Changed all Mods Tools references to FMods Tools (except internal mod name entry, for compatibility reasons)

## [2.5] - 2024-05-07
- Added the new custom `instutility` binary
- autoinstall.lst code refactory

## [2.6] - 2024-05-12
- Removed FoMoCo `utserviceutility` requirement.
- Updated `instutility` binary to version 1.2. It now mimic reboot command of FoMoCo `utserviceutility`
- Added a replice of `utserviceutility` binary, it's written from scratch without violating any FoMoCo Copyright, and it has been added purely to keep backward compatibility with olds mods and apps. Big thanks to *bigunclemax*!

## [2.7] - 2024-05-24
- Updated `instutility` binary to version 1.3

## [2.8] - 2024-05-26
- Added `jq` binary utility

## [2.9] - 2024-06-13
- Fixed instutility execution for 'virgin' systems without any previous FMods Tools version.

## [3.0] - 2025-11-24 **Internal Release**
- Added qml2shell binary.
- Added FMods scritps/binaries global launcher
  From now on, this package MUST BE REINSTALLED in case of Sync 3 build upgrade/downgrade.

## [3.1] - 2025-12-16 **Internal Release**
- Fixed some autoinstall issues. Thanks PascalKolkman for beta testing it.

## [3.2] - 2026-01-18
- Updated GNU `patch` utility to latest [version 2.8](https://savannah.gnu.org/news/?id=10741)
- Modified the new `patch` utility to ignore EOL differences on non empty lines and to suppress a new security check introduced in version 2.7. **FYI, finally EOL are no longer a pain in the ass.**
- Updated FMods `instutility` to version 1.5. This new version uses OpenGL ES 2.0 to draw on screen and can display standard .png images (RGB565 support is no longer available)

## [3.3] - 2026-03-02
- Added `srcvirtutility` binary

## [3.4] - 2026-08-10
- Added patched `my-hid` and OEM `devh-usb.so` binaries [Credits to BigUncleMax](https://github.com/bigunclemax)

## [3.5] - 2026-11-26
- Added shared `libSDL3input` library.
  Until now every game and app was statically linked to the input library, so any fix or new feature in it required a new release of each game.
  Now they all load the shared library from the tools package, so updating FMods Tools is enough to fix or improve gamepad input in every app that uses it.