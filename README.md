# CatRadio

[![Build](https://github.com/PianetaRadio/CatRadio/actions/workflows/build.yml/badge.svg?branch=main)](https://github.com/PianetaRadio/CatRadio/actions/workflows/build.yml)
[![Release](https://img.shields.io/github/v/release/PianetaRadio/CatRadio)](https://github.com/PianetaRadio/CatRadio/releases/latest)
[![License](https://img.shields.io/github/license/PianetaRadio/CatRadio)](LICENSE)
[![Total downloads](https://img.shields.io/github/downloads/PianetaRadio/CatRadio/total?label=total%20downloads)](https://github.com/PianetaRadio/CatRadio/releases)
[![Latest downloads](https://img.shields.io/github/downloads/PianetaRadio/CatRadio/latest/total?label=latest%20release%20downloads)](https://github.com/PianetaRadio/CatRadio/releases/latest)

**CatRadio** is a free, open source, multiplatform radio control (CAT) program for amateur radio transceivers and receivers. It puts the main radio controls in a single window, so you don't have to dig through the radio's menus.

It is written in C++ with [Qt](https://www.qt.io/) and uses the [Hamlib](https://github.com/Hamlib/Hamlib) library to talk to the radio.

More info (in Italian): <https://www.pianetaradio.it/blog/catradio/>

![CatRadio](https://www.pianetaradio.it/wp-content/uploads/2022/04/catradio_1.2.0_01.png)

## Features

- Control of the main transceiver functions and levels (VFO, mode, filters, band)
- Interactive VFO dial and frequency display, with sub VFO support
- Clarifier (RIT/XIT), split, repeater shift, CTCSS and DCS
- Meters with peak hold and high SWR indicator
- CW and voice keyer
- Local or remote (network) radio connection
- Light and dark themes

Which functions are available depends on your radio and its Hamlib backend.

## Supported radios

CatRadio works with the many Yaesu, Icom, Kenwood, Elecraft and other radios supported by Hamlib. See the [list of supported radios](https://github.com/Hamlib/Hamlib/wiki/Supported-Radios).

## Download

All versions are on the [Releases page](https://github.com/PianetaRadio/CatRadio/releases).

### Builds

| System | Arch | For | Qt | Hamlib |
|---|---|---|---|---|
| Windows | x64 | PC, 64-bit | 6.5.3 | Official w64 binaries |
| Windows | x86 | PC, 32-bit | 5.15.2 | Official w32 binaries |
| Ubuntu 24.04 (noble) | amd64 | PC, 64-bit | 6 (distro) | Built from source |
| Ubuntu 26.04 (resolute) | amd64 | PC, 64-bit | 6 (distro) | Built from source |
| Debian 13 (trixie) | amd64 | PC, 64-bit | 6 (distro) | Built from source |
| Debian 13 (trixie) | arm64 | Raspberry Pi, 64-bit OS | 6 (distro) | Built from source |
| Debian 13 (trixie) | armhf | Raspberry Pi, 32-bit OS | 6 (distro) | Built from source |
| Debian 12 (bookworm) | armhf | Raspberry Pi, 32-bit OS | 5 (distro) | Built from source |

The latest Hamlib release available at build time is used.

The `armhf` packages are ARMv7: they need a Raspberry Pi 2 or later (not Pi 1 or Zero).

### Packages

| Type | File name | Contents |
|---|---|---|
| Windows ZIP | `catradio-<version>-windows-<arch>.zip` | CatRadio, Qt and Hamlib DLLs, `rigctld` |
| Debian package | `catradio_<version>+<distro>_<arch>.deb` | CatRadio, `libhamlib`, `rigctld`, desktop entry |
| Linux archive | `catradio-<version>-<distro>-<arch>.tar.gz` | Same files as the `.deb` (Qt not included) |

## Installation

Download the package for your system, then:

- **Windows:** extract the ZIP into a folder of your choice and run the CatRadio executable.
- **Debian and Ubuntu:** install the `.deb` package from the download folder with `sudo apt install ./catradio_<version>+<distro>_<arch>.deb`.
- **Linux archive:** extract the `.tar.gz`. Qt must be installed separately.

Guides (in Italian): [Linux](https://www.pianetaradio.it/blog/catradio-su-linux/) · [Raspberry Pi](https://www.pianetaradio.it/blog/catradio-su-raspberry-pi/)

## Configuration

Open **Config → Radio**:

| Setting | Description |
|---|---|
| Model | Your radio model |
| COM Port | Serial port connected to the radio |
| Speed | Serial baud rate |
| Refresh Rate | Polling interval in ms. 100–200 ms is usually enough; increase it for slow radios or when sharing the radio through `rigctld` |
| CI-V Address | Icom only, in hexadecimal (without the trailing `h`) |
| Full polling | Periodically reads all radio parameters. Disable it if the program is slow or unresponsive |

In **Config → Setup** you can choose the VFO display tuning mode and the theme.

## Remote operation and sharing the radio

With Hamlib's [`rigctld`](https://github.com/Hamlib/Hamlib/wiki/Network-Device-Control), several programs (WSJT-X, FLDIGI, logging software) can use the radio at the same time, also over the network.

1. On the computer connected to the radio, start `rigctld`:

   ```
   rigctld -m <model number> -r <serial port> -s <baud rate>
   ```

2. In CatRadio (and in the other programs) select model **#2 NET rigctl** and enter `IPaddress:port` as the path, for example `127.0.0.1:4532` for the local machine.

See also: [using CatRadio with Log4OM](https://www.pianetaradio.it/blog/catradio-e-log4om/) (in Italian).

## Building from source

Requirements:

- Qt 5 or Qt 6 ([open source edition](https://www.qt.io/download-open-source))
- Hamlib, latest stable release ([build instructions](https://www.pianetaradio.it/blog/hamlib/), in Italian)

Open `CatRadio.pro` in Qt Creator and build, or from the command line:

```
git clone https://github.com/PianetaRadio/CatRadio.git
cd CatRadio
qmake CatRadio.pro
make
```

## Feedback and contributing

Bug reports, suggestions and contributions are welcome through [Issues](https://github.com/PianetaRadio/CatRadio/issues) and pull requests. When reporting a problem, please include your radio model, operating system and CatRadio version.

## License

CatRadio is distributed under the [GNU GPL v3](LICENSE), without any warranty.
