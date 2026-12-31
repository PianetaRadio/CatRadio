CatRadio - GitHub Actions workflows
===================================

FILES
-----
build.yml    Builds and packages CatRadio.
             Runs on push and pull request to "main", and is reused by
             release.yml.
release.yml  Publishes a release. Runs when a "v*" tag is pushed.

Related files: CatRadio.pro (version number and
build settings) and scripts/build-deb.sh (Linux .deb and .tar.gz packaging).


BUILDS
------
System                  Arch    Qt            Hamlib
Windows                 x64     6.5.3         official w64 binaries
Windows                 x86     5.15.2        official w32 binaries
Ubuntu 24.04 (noble)    amd64   6 (distro)    built from source
Debian 13 (trixie)      arm64   6 (distro)    built from source
Debian 13 (trixie)      armhf   6 (distro)    built from source
Debian 12 (bookworm)    armhf   5 (distro)    built from source

The latest Hamlib release available at build time is used.
The armhf packages are ARMv7: Raspberry Pi 2 or later (not Pi 1 / Zero).


OUTPUT
------
Type             File name                                Contents
Windows ZIP      catradio-<version>-windows-<arch>.zip    CatRadio, Qt and Hamlib
                                                          DLLs, rigctld
Debian package   catradio_<version>+<distro>_<arch>.deb   CatRadio, libhamlib,
                                                          rigctld, desktop entry
Linux archive    catradio-<version>-<distro>-<arch>.tar.gz
                                                          Same files as the .deb
                                                          (Qt not included)
Checksums        SHA256SUMS                               Releases only

All packages also include CatRadio's LICENSE and ChangeLog.txt, and the
Hamlib license files (LICENSE.txt, COPYING.txt, COPYING.LIB.txt):
  Windows ZIP:     root folder and Hamlib\
  .deb, .tar.gz:   usr/share/doc/catradio/ and usr/share/doc/catradio/Hamlib/
The QDarkStyleSheet LICENSE.rst (from qdarkstyle/ in the repository) is in
a QDarkStyleSheet folder next to the Hamlib one.

GitHub artifacts are named catradio-<system>-<arch>-<format>
(e.g. catradio-trixie-arm64-deb) and are kept for 30 days.


VERSION
-------
The number is read from VERSION in CatRadio.pro.
  Development build:  1.5.0~git<commit date>.<short sha>
  Release:            1.5.0


HOW TO RELEASE
--------------
1. Update VERSION in CatRadio.pro, commit and push.
2. Check that build.yml succeeds on "main".
3. Push a tag matching VERSION:
       git tag v1.5.0
       git push origin v1.5.0
4. release.yml builds everything and creates a DRAFT release.
5. Test the files, edit the notes and press "Publish release".

The release is created only if all builds succeed.
