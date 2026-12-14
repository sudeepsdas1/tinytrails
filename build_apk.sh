#!/usr/bin/env bash
# Builds the Tiny Trails debug APK.
# Needs network access to dl.google.com, maven.google.com, services.gradle.org and repo.maven.apache.org.
set -euo pipefail
cd "$(dirname "$0")"
export PATH=/opt/node24/bin:$PATH
export ANDROID_HOME="${ANDROID_HOME:-$HOME/android-sdk}"
export ANDROID_SDK_ROOT="$ANDROID_HOME"

if [ ! -x "$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" ]; then
  echo "Installing Android command-line tools..."
  mkdir -p "$ANDROID_HOME/cmdline-tools" /tmp/cltools
  curl -fsSL -o /tmp/cltools/cl.zip "https://dl.google.com/android/repository/commandlinetools-linux-13114758_latest.zip"
  unzip -q -o /tmp/cltools/cl.zip -d /tmp/cltools
  rm -rf "$ANDROID_HOME/cmdline-tools/latest" && mv /tmp/cltools/cmdline-tools "$ANDROID_HOME/cmdline-tools/latest"
fi
yes | "$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" --licenses >/dev/null || true
"$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" "platform-tools" "platforms;android-37" "build-tools;37.0.0" >/dev/null

node build.mjs
npx cap sync android
cd android
echo "sdk.dir=$ANDROID_HOME" > local.properties
./gradlew --no-daemon assembleDebug
cp app/build/outputs/apk/debug/app-debug.apk ../TinyTrails-Level1-preview.apk
echo "APK ready: TinyTrails-Level1-preview.apk"
