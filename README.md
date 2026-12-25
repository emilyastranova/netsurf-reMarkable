# NetSurf-reMarkable

This is a fork of [alex0809/netsurf-reMarkable](https://github.com/alex0809/netsurf-reMarkable) by Alex Friesenhahn, who did the work of bringing NetSurf to the reMarkable and no longer maintains it. The original is archived.

NetSurf is a lightweight and portable open-source web browser. This project adapts NetSurf for the reMarkable E Ink tablet.
This repository contains the code for to building and releasing new versions.

## What is different in this fork

- JavaScript is built in and turned on.
- Pages update when a script changes them, so simple web games and other interactive pages work. Only the part of the screen that changed is refreshed.
- More for scripts to use: `querySelector`, `classList`, `dataset`, `localStorage`, focus, keyboard and form events, element sizes and scrolling.
- WebP images.
- Elements with a fixed position stay in place while the page scrolls, and can be tapped.
- Text keeps its spacing at any scale, symbols missing from one font come from another, and dotted and dashed lines are drawn.
- Form controls line up with the text beside them.

### Known limits

- Only tested on a reMarkable 2. The original supports the reMarkable 1 too, but this fork has not been tried on it.
- There is no flexbox or grid layout, so some modern pages look plain or cramped.
- Pages with frames do not update when a script changes them.
- Elements a script creates may stay in memory after the script is done with them, so memory use grows slowly on a page that makes many. Closing the browser clears it.

## Installation

There are no ready-made downloads of this fork yet: [build it](#local-build-and-installation).
`opkg install netsurf` from [Toltec](https://toltec-dev.org) and the releases of the original repository install the original version, without the changes above.

If you already have NetSurf from Toltec, you can replace just its binary after building. Keep a copy of the old one:

```
ssh root@10.11.99.1 cp /opt/bin/netsurf /opt/bin/netsurf.bak
scp build/netsurf/nsfb root@10.11.99.1:/opt/bin/netsurf
```

Then set `enable_javascript:1` in `/opt/usr/share/netsurf/Choices` to turn on JavaScript.

## Usage

The 'a' in the bottom-right corner screen toggles the keyboard.

More usage information may be found on the [official NetSurf website](https://www.netsurf-browser.org/documentation/#User).

### Local build and installation

#### Requirements

The build itself is done in a Docker container, so apart from Docker and make, there
should be no additional requirements.

`make` prints a list of all available commands by default.

#### Build

`make image` to build the Docker image with the toolchain, then `make build` to build netsurf.
The resulting netsurf binary is `build/netsurf/nsfb`.

> MacOS note:
> There is an [open issue](https://github.com/alex0809/netsurf-reMarkable/issues/21) with the build when using a bind-mounted build directory.
> A workaround will be automatically enabled when running `make build` under MacOS, please see the ticket for details.

#### Installation

`make install` to build and then install the updated binary to the device.
This will use `scp` to copy the binary and required files to the device.
Device address used is by default `10.11.99.1` (i.e. reMarkable connected to your PC via USB), but can be overridden with the `INSTALL_DESTINATION` variable.
The netsurf binary will be copied to `~/netsurf`, and the required resources are copied to `~/.netsurf`.

The font files defined in the configuration file `~/.netsurf/Choices` must exist.
You can either install the pre-configured fonts via opkg, or copy your own preferred fonts to the device and adapt the `Choices` file.

Installation of pre-configured fonts:
```
opkg install dejavu-fonts-ttf-DejaVuSans dejavu-fonts-ttf-DejaVuSans-Bold dejavu-fonts-ttf-DejaVuSans-BoldOblique dejavu-fonts-ttf-DejaVuSans-Oblique dejavu-fonts-ttf-DejaVuSerif dejavu-fonts-ttf-DejaVuSerif-Bold dejavu-fonts-ttf-DejaVuSerif-Italic dejavu-fonts-ttf-DejaVuSansMono dejavu-fonts-ttf-DejaVuSansMono-Bold
```

`make uninstall` to remove the binary and other installed files from the device.

## Local development

`make checkout` to set up the workspace for local development.
This will prepare the `build/` directory by cloning the HEAD of all forked code repositories.

The build script (called when running `make build`) will only clone missing repositories,
so any local changes will be picked up with the next build.

To use clangd language server, you can run `make clangd-build`, which will prepare a Docker container
clangd and compile-commands set up.
After the build is complete, you can can start the container with `make clangd-start`, and access with
[clangd_docker.sh](scripts/clangd_docker.sh).

## Related repositories

- [libnsfb-reMarkable](https://github.com/alex0809/libnsfb-reMarkable): fork of libnsfb with reMarkable-specific code for drawing to the screen and input handling
- [netsurf-base-reMarkable](https://github.com/emilyastranova/netsurf-base-reMarkable/tree/live-updates): the browser code of this fork, on the `live-updates` branch
- [alex0809/netsurf-base-reMarkable](https://github.com/alex0809/netsurf-base-reMarkable): the fork of netsurf that it is based on

Small fixes to libdom, libcss and nsgenbind are in [scripts/patches](scripts/patches) and are applied during the build.
