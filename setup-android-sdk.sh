#!/usr/bin/env bash
# Installs JDK 17 + Android SDK (platform 34) for building the APK.
set -euo pipefail

ANDROID_HOME="${ANDROID_HOME:-$HOME/android-sdk}"
ZIP="commandlinetools-linux-11076708_latest.zip"

if [ "${SKIP_APT:-0}" != "1" ] && command -v apt-get >/dev/null; then
  sudo apt-get update
  sudo apt-get install -y openjdk-17-jdk curl unzip
fi

mkdir -p "$ANDROID_HOME/cmdline-tools"
if [ ! -d "$ANDROID_HOME/cmdline-tools/latest" ]; then
  curl -fsSL -o "/tmp/$ZIP" "https://dl.google.com/android/repository/$ZIP"
  unzip -q "/tmp/$ZIP" -d "$ANDROID_HOME/cmdline-tools"
  mv "$ANDROID_HOME/cmdline-tools/cmdline-tools" "$ANDROID_HOME/cmdline-tools/latest"
  rm "/tmp/$ZIP"
fi

export ANDROID_HOME
export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools"

yes | sdkmanager --licenses >/dev/null 2>&1 || true
sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"

cat <<MSG

Done. Add these to your shell profile (~/.bashrc):
  export ANDROID_HOME="$ANDROID_HOME"
  export PATH="\$PATH:\$ANDROID_HOME/cmdline-tools/latest/bin:\$ANDROID_HOME/platform-tools"
MSG
