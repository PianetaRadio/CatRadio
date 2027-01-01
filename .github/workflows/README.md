# CatRadio – GitHub Actions workflows

## Files

| File | Purpose |
|---|---|
| `build.yml` | Builds and packages CatRadio. Runs on push and pull request to `main`, and is reused by `release.yml`. |
| `release.yml` | Publishes a release. Runs when a release is published. |

Related files: `CatRadio.pro` (version number and build settings) and `scripts/build-deb.sh` (Linux `.deb` and `.tar.gz` packaging).

## Builds

| System | Arch | Qt | Hamlib |
|---|---|---|---|
| Windows | x64 | 6.5.3 | official w64 binaries |
| Windows | x86 | 5.15.2 | official w32 binaries |
| Ubuntu 24.04 (noble) | amd64 | 6 (distro) | built from source |
| Ubuntu 26.04 (resolute) | amd64 | 6 (distro) | built from source |
| Debian 13 (trixie) | amd64 | 6 (distro) | built from source |
| Debian 13 (trixie) | arm64 | 6 (distro) | built from source |
| Debian 13 (trixie) | armhf | 6 (distro) | built from source |
| Debian 12 (bookworm) | armhf | 5 (distro) | built from source |
| Debian 11 (bullseye) | armhf | 5 (distro) | built from source |

The latest Hamlib release available at build time is used.

> **Note:** the armhf packages are ARMv7: Raspberry Pi 2 or later (not Pi 1 / Zero).

## Output

| Type | File name | Contents |
|---|---|---|
| Windows ZIP | `catradio-<version>-windows-<arch>.zip` | CatRadio, `catradio.png`, Qt and Hamlib DLLs, `rigctld` |
| Debian package | `catradio_<version>+<distro>_<arch>.deb` | CatRadio, `libhamlib`, `rigctld`, desktop entry |
| Linux archive | `catradio-<version>-<distro>-<arch>.tar.gz` | Same files as the `.deb` (Qt not included) |
| Checksums | `SHA256SUMS` | Releases only |

GitHub artifacts are named `catradio-<system>-<arch>-<format>` (e.g. `catradio-trixie-arm64-deb`) and are kept for 7 days.

### License files

All packages also include:

- CatRadio’s `LICENSE` and `ChangeLog.txt`
- the Hamlib license files (`LICENSE.txt`, `COPYING.txt`, `COPYING.LIB.txt`)
- the QDarkStyleSheet `LICENSE.rst` (from `qdarkstyle/` in the repository)

| Package | CatRadio | Hamlib | QDarkStyleSheet |
|---|---|---|---|
| Windows ZIP | root folder | `Hamlib\` | `QDarkStyleSheet\` |
| `.deb`, `.tar.gz` | `usr/share/doc/catradio/` | `usr/share/doc/catradio/Hamlib/` | `usr/share/doc/catradio/QDarkStyleSheet/` |

## Version

The number is read from `VERSION` in `CatRadio.pro`.

| Build | Version |
|---|---|
| Development | `1.5.0~git<commit date>.<short sha>` |
| Release | `1.5.0` |

## How to release

1. Update `VERSION` in `CatRadio.pro`, commit and push.
2. Check that `build.yml` succeeds on `main` and test the files.
3. On GitHub open **Releases → Draft a new release**, choose the tag `v<version>` (existing or new), write the notes and press **Publish release**.
4. `release.yml` builds the tagged commit and adds the files to the release.

The files appear only when all builds succeed. Saving a draft does not start the workflow.
