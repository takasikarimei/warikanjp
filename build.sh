#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
ANDROID_JAR="${ANDROID_JAR:-$ROOT/tools/android-35/android.jar}"
SRC="$ROOT/app/src/main"; BUILD="$ROOT/build"; OUT="${OUT:-$ROOT/dist/warikanjp-v0.1.0.apk}"
KEYSTORE="${KEYSTORE:-$ROOT/warikanjp-release.keystore}"; KEY_ALIAS="${KEY_ALIAS:-warikanjp}"
[ -n "${JAVA_HOME:-}" ] && export PATH="$JAVA_HOME/bin:$PATH"
[ -n "${ANDROID_BUILD_TOOLS:-}" ] && export PATH="$ANDROID_BUILD_TOOLS:$PATH"
: "${KEYSTORE_PASS:?KEYSTORE_PASS required}"
rm -rf "$BUILD"; mkdir -p "$BUILD/classes" "$BUILD/dex" "$(dirname "$OUT")"
aapt2 link -o "$BUILD/base.apk" -I "$ANDROID_JAR" --manifest "$SRC/AndroidManifest.xml" --version-code 1 --version-name 0.1.0
find "$SRC/java" -name '*.java' > "$BUILD/sources.txt"
javac -encoding UTF-8 -source 8 -target 8 -cp "$ANDROID_JAR" -d "$BUILD/classes" @"$BUILD/sources.txt"
d8 --min-api 26 --lib "$ANDROID_JAR" --output "$BUILD/dex" $(find "$BUILD/classes" -name '*.class')
cp "$BUILD/base.apk" "$BUILD/unsigned.apk"
cd "$BUILD/dex" && zip -q "$BUILD/unsigned.apk" classes.dex && cd "$ROOT"
zipalign -f -p 4 "$BUILD/unsigned.apk" "$BUILD/aligned.apk"
if [ ! -f "$KEYSTORE" ]; then
  keytool -genkeypair -keystore "$KEYSTORE" -alias "$KEY_ALIAS" -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$KEYSTORE_PASS" -keypass "$KEYSTORE_PASS" -dname "CN=warikanjp, O=warikanjp, C=JP"
fi
apksigner sign --ks "$KEYSTORE" --ks-key-alias "$KEY_ALIAS" --ks-pass "pass:$KEYSTORE_PASS" \
  --key-pass "pass:$KEYSTORE_PASS" --out "$OUT" "$BUILD/aligned.apk"
apksigner verify --verbose "$OUT" | head -5
zipalign -c -p 4 "$OUT" && echo "zipalign: OK"
ls -lh "$OUT"
