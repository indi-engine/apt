#!/bin/bash

set -euo pipefail

# Shortcuts
VERSION="${1:?Version is required}"
ARCH="${2:-all}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUTPUT="$ROOT/build"
PACKAGE="indi_${VERSION}_${ARCH}"
DIR="$OUTPUT/$PACKAGE"

# Prepare package directories
rm -rf "$DIR"
install -d -m 755 "$DIR/DEBIAN"
install -d -m 755 "$DIR/usr/bin"

# Compile bash into binary executable
SOURCE="$OUTPUT/indi-$VERSION.sh"
sed "s/@VERSION@/$VERSION/g" "$ROOT/indi" > "$SOURCE"
shc -f "$SOURCE" -o "$DIR/usr/bin/indi" -r
rm -f "$SOURCE" "$SOURCE.x.c"
chmod 755 "$DIR/usr/bin/indi"

# Generate package metadata and set permissions
cat > "$DIR/DEBIAN/control" <<EOF
Package: indi
Version: $VERSION
Section: admin
Priority: optional
Architecture: $ARCH
Maintainer: Indi Engine <pavel@indi-engine.ai>
Depends: bash
Homepage: https://indi-engine.ai
Description: Indi Phoenix CLI
 Backup and restore
EOF
chmod 644 "$DIR/DEBIAN/control"

# Build package
dpkg-deb --root-owner-group --build "$DIR" "$OUTPUT/$PACKAGE.deb"

# Remove temporary package directory
rm -rf "$DIR"

# Print status
echo "Package built: $OUTPUT/$PACKAGE.deb"
