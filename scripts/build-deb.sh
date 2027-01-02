#!/bin/bash
set -e

RAW_VERSION="${1:-1.5.0}"
VERSION="${RAW_VERSION#v}"
ARCH="${2:-$(dpkg --print-architecture)}"
HAMLIB_PREFIX="${3:-/opt/hamlib}"
DISTRO="${4:-$(. /etc/os-release && echo "$VERSION_CODENAME")}"
PKG_NAME="catradio"
APP_VERSION="${VERSION}"
VERSION="${APP_VERSION}+${DISTRO}"
STAGE_DIR="deb_build/${PKG_NAME}_${VERSION}_${ARCH}"

echo "Creating Debian package for ${PKG_NAME} v${VERSION} (${ARCH}) with Hamlib from ${HAMLIB_PREFIX}..."

rm -rf deb_build
mkdir -p "${STAGE_DIR}/DEBIAN"
mkdir -p "${STAGE_DIR}/usr/bin"
mkdir -p "${STAGE_DIR}/usr/lib/catradio"
mkdir -p "${STAGE_DIR}/usr/share/applications"
mkdir -p "${STAGE_DIR}/usr/share/pixmaps"

# Main executable
install -m 755 CatRadio "${STAGE_DIR}/usr/bin/catradio"
strip "${STAGE_DIR}/usr/bin/catradio"
# Look for libhamlib in /usr/lib/catradio
patchelf --set-rpath '$ORIGIN/../lib/catradio' "${STAGE_DIR}/usr/bin/catradio"
ln -s catradio "${STAGE_DIR}/usr/bin/CatRadio"

# Bundle the latest Hamlib and rigctld in /usr/lib/catradio
cp -a "${HAMLIB_PREFIX}"/lib/libhamlib.so* "${STAGE_DIR}/usr/lib/catradio/"
find "${STAGE_DIR}/usr/lib/catradio/" -type f -name "libhamlib.so*" -exec strip --strip-unneeded {} +

if [ -f "${HAMLIB_PREFIX}/bin/rigctld" ]; then
    install -m 755 "${HAMLIB_PREFIX}/bin/rigctld" "${STAGE_DIR}/usr/lib/catradio/rigctld"
    strip "${STAGE_DIR}/usr/lib/catradio/rigctld"
    patchelf --set-rpath '$ORIGIN' "${STAGE_DIR}/usr/lib/catradio/rigctld"
fi

# License files and changelog
DOC_DIR="${STAGE_DIR}/usr/share/doc/${PKG_NAME}"
mkdir -p "${DOC_DIR}/Hamlib"
install -m 644 LICENSE ChangeLog.txt "${DOC_DIR}/"
for f in LICENSE COPYING COPYING.LIB; do
    install -m 644 "${HAMLIB_PREFIX}/${f}" "${DOC_DIR}/Hamlib/${f}.txt"
done
install -D -m 644 qdarkstyle/LICENSE.rst "${DOC_DIR}/QDarkStyleSheet/LICENSE.rst"

# Icon and .desktop file
install -m 644 catradio.png "${STAGE_DIR}/usr/share/pixmaps/catradio.png"

cat <<EOF > "${STAGE_DIR}/usr/share/applications/CatRadio.desktop"
[Desktop Entry]
Name=CatRadio
Comment=CAT Radio Control Software
Exec=/usr/bin/catradio
Icon=catradio
Terminal=false
Type=Application
Categories=HamRadio;Utility;
StartupNotify=true
EOF
chmod 644 "${STAGE_DIR}/usr/share/applications/CatRadio.desktop"

# Compute dependencies automatically (Qt5 or Qt6 + libusb, without relying on the system libhamlib4)
mkdir -p debian
cat <<EOF > debian/control
Source: ${PKG_NAME}

Package: ${PKG_NAME}
Architecture: any
EOF

SHLIB_OUTPUT=$(dpkg-shlibdeps -O \
    -l"${STAGE_DIR}/usr/lib/catradio" \
    --ignore-missing-info \
    "${STAGE_DIR}/usr/bin/catradio" \
    "${STAGE_DIR}/usr/lib/catradio/rigctld" \
    "${STAGE_DIR}/usr/lib/catradio/"libhamlib.so.*.*)
rm -rf debian
SHLIB_DEPS=$(echo "${SHLIB_OUTPUT}" | sed -n 's/^shlibs:Depends=//p')
if [ -z "${SHLIB_DEPS}" ]; then
    echo "ERROR: no package dependencies found" >&2
    exit 1
fi

INSTALLED_SIZE=$(du -sk "${STAGE_DIR}/usr" | cut -f1)
HAMLIB_VER=$("${HAMLIB_PREFIX}/bin/rigctl" --version 2>/dev/null | head -n1 || echo "Hamlib latest")

cat <<EOF > "${STAGE_DIR}/DEBIAN/control"
Package: ${PKG_NAME}
Version: ${VERSION}
Section: hamradio
Priority: optional
Architecture: ${ARCH}
Installed-Size: ${INSTALLED_SIZE}
Depends: ${SHLIB_DEPS}
Maintainer: PianetaRadio <pianetaradio@pianetaradio.it>
Homepage: https://www.pianetaradio.it/blog/catradio/
Description: Radio control software (CAT) for amateur radio transceivers
 CatRadio is a CAT control application with bundled ${HAMLIB_VER}.
 Supports VFO control, digital S-Meter, CW WinKeyer,
 voice memory keyer, and remote network operation via rigctld.
EOF

cat <<'EOF' > "${STAGE_DIR}/DEBIAN/postinst"
#!/bin/sh
set -e
if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database -q || true
fi
echo "--------------------------------------------------------"
echo " CatRadio installed successfully (with up-to-date bundled Hamlib)!"
echo " To access the USB ports (/dev/ttyUSB* or /dev/ttyACM*):"
echo "   sudo usermod -aG dialout \$USER"
echo "--------------------------------------------------------"
EOF
chmod 755 "${STAGE_DIR}/DEBIAN/postinst"

dpkg-deb --root-owner-group --build "${STAGE_DIR}" "catradio_${VERSION}_${ARCH}.deb"
echo "Package created: catradio_${VERSION}_${ARCH}.deb"
# Portable archive with the same files as the .deb package
TARNAME="${PKG_NAME}-${APP_VERSION}-${DISTRO}-${ARCH}"
TARBALL="${TARNAME}.tar.gz"
tar -czf "${TARBALL}" --owner=0 --group=0 \
    --transform "s,^usr,${TARNAME}/usr," \
    -C "${STAGE_DIR}" usr
echo "Archive created: ${TARBALL}"
