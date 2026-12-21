# نبتة (Nabta) — Focus timer

HTML/CSS/JS app wrapped with Capacitor → Android APK.

## Option A: local machine (Linux)
    ./setup-android-sdk.sh          # JDK 17 + Android SDK 34
    npm install
    npx cap add android             # once
    npm run build:apk
    # APK: android/app/build/outputs/apk/debug/app-debug.apk

## Option B: Docker (no local install)
    docker build -t nabta-env .
    docker run --rm -v "$PWD":/app nabta-env bash -c "npm install && npx cap add android && npm run build:apk"

## Preview in browser
    cd www && python3 -m http.server 8080
