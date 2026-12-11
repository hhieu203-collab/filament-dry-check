#!/bin/zsh
# Builds "Kiểm tra sấy nhựa.app" (universal: Apple Silicon + Intel) and a zip in dist/.
set -euo pipefail
cd "$(dirname "$0")/.."
NAME="Kiểm tra sấy nhựa"
VERSION="${1:-1.0.0}"
OUT=dist; APP="$OUT/$NAME.app"
rm -rf "$OUT"; mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources/web/icons"

for arch in arm64 x86_64; do
  swiftc -O -target $arch-apple-macos13.0 mac/main.swift -o "$OUT/app-$arch"
done
lipo -create "$OUT/app-arm64" "$OUT/app-x86_64" -output "$APP/Contents/MacOS/app"
rm "$OUT"/app-*

cp index.html manifest.webmanifest "$APP/Contents/Resources/web/"
cp icons/*.png "$APP/Contents/Resources/web/icons/"

ICONSET="$OUT/AppIcon.iconset"; mkdir -p "$ICONSET"
for s in 16 32 128 256 512; do
  sips -z $s $s icons/icon-1024.png --out "$ICONSET/icon_${s}x${s}.png" >/dev/null
  sips -z $((s*2)) $((s*2)) icons/icon-1024.png --out "$ICONSET/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$ICONSET" -o "$APP/Contents/Resources/AppIcon.icns"; rm -rf "$ICONSET"

cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>$NAME</string>
  <key>CFBundleDisplayName</key><string>$NAME</string>
  <key>CFBundleIdentifier</key><string>io.github.filament-dry-check</string>
  <key>CFBundleExecutable</key><string>app</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$VERSION</string>
  <key>CFBundleVersion</key><string>$VERSION</string>
  <key>CFBundleDevelopmentRegion</key><string>vi</string>
  <key>LSMinimumSystemVersion</key><string>13.0</string>
  <key>NSHighResolutionCapable</key><true/>
  <key>LSApplicationCategoryType</key><string>public.app-category.utilities</string>
</dict></plist>
PLIST

codesign --force --deep --sign - "$APP"
ditto -c -k --keepParent "$APP" "$OUT/Kiem-tra-say-nhua-mac-$VERSION.zip"
echo "Built $APP and $OUT/Kiem-tra-say-nhua-mac-$VERSION.zip"
