#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

ENV_FILE="${ENV_FILE:-scripts/firebase_distribution.env}"
REQUESTED_DISTRIBUTE_PLATFORMS="${DISTRIBUTE_PLATFORMS:-}"
if [[ -f "$ENV_FILE" ]]; then
  # shellcheck disable=SC1090
  source "$ENV_FILE"
fi
if [[ -n "$REQUESTED_DISTRIBUTE_PLATFORMS" ]]; then
  DISTRIBUTE_PLATFORMS="$REQUESTED_DISTRIBUTE_PLATFORMS"
fi

RELEASE_NOTES="${RELEASE_NOTES:-El Begayga test build}"
BUILD_MODE="${BUILD_MODE:-release}"
DISTRIBUTE_PLATFORMS="${DISTRIBUTE_PLATFORMS:-android,ios}"

read_android_app_id() {
  local config_path
  for config_path in android/app/google-services.json android/google-services.json; do
    if [[ -f "$config_path" ]]; then
      sed -nE 's/.*"mobilesdk_app_id"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' "$config_path" | head -n 1
      return
    fi
  done
}

read_ios_app_id() {
  local config_path="ios/Runner/GoogleService-Info.plist"
  if [[ -f "$config_path" ]] && command -v /usr/libexec/PlistBuddy >/dev/null 2>&1; then
    /usr/libexec/PlistBuddy -c 'Print GOOGLE_APP_ID' "$config_path" 2>/dev/null || true
  fi
}

FIREBASE_ANDROID_APP_ID="${FIREBASE_ANDROID_APP_ID:-$(read_android_app_id)}"
FIREBASE_IOS_APP_ID="${FIREBASE_IOS_APP_ID:-$(read_ios_app_id)}"

if ! command -v flutter >/dev/null 2>&1; then
  echo "flutter command not found."
  exit 1
fi

if ! command -v firebase >/dev/null 2>&1; then
  echo "firebase CLI not found. Install it with: npm install -g firebase-tools"
  exit 1
fi

contains_platform() {
  local platform="$1"
  [[ ",$DISTRIBUTE_PLATFORMS," == *",$platform,"* ]]
}

distribute_to_firebase() {
  local artifact_path="$1"
  local firebase_app_id="$2"

  local args=(
    appdistribution:distribute "$artifact_path"
    --app "$firebase_app_id"
    --release-notes "$RELEASE_NOTES"
  )

  if [[ -n "${FIREBASE_GROUPS:-}" ]]; then
    args+=(--groups "$FIREBASE_GROUPS")
  fi

  if [[ -n "${FIREBASE_TESTERS:-}" ]]; then
    args+=(--testers "$FIREBASE_TESTERS")
  fi

  if [[ -n "${FIREBASE_TOKEN:-}" ]]; then
    args+=(--token "$FIREBASE_TOKEN")
  fi

  echo "Uploading $artifact_path to Firebase App Distribution..."
  firebase "${args[@]}"
}

if contains_platform android; then
  : "${FIREBASE_ANDROID_APP_ID:?Set FIREBASE_ANDROID_APP_ID in $ENV_FILE or set DISTRIBUTE_PLATFORMS=ios.}"

  echo "Building Android APK ($BUILD_MODE)..."
  flutter build apk "--$BUILD_MODE"

  APK_PATH="build/app/outputs/flutter-apk/app-${BUILD_MODE}.apk"
  if [[ ! -f "$APK_PATH" ]]; then
    echo "No APK found at $APK_PATH."
    exit 1
  fi

  distribute_to_firebase "$APK_PATH" "$FIREBASE_ANDROID_APP_ID"
fi

if contains_platform ios; then
  : "${FIREBASE_IOS_APP_ID:?Set FIREBASE_IOS_APP_ID in $ENV_FILE or set DISTRIBUTE_PLATFORMS=android.}"

  IPA_DIR="build/ios/ipa"
  build_args=(ipa "--$BUILD_MODE")

  if [[ -n "${EXPORT_OPTIONS_PLIST:-}" ]]; then
    build_args+=(--export-options-plist "$EXPORT_OPTIONS_PLIST")
  fi

  echo "Building iOS IPA ($BUILD_MODE)..."
  flutter build "${build_args[@]}"

  IPA_PATH="$(find "$IPA_DIR" -maxdepth 1 -name '*.ipa' -type f -print | sort | tail -n 1)"
  if [[ -z "$IPA_PATH" ]]; then
    echo "No IPA found in $IPA_DIR."
    exit 1
  fi

  distribute_to_firebase "$IPA_PATH" "$FIREBASE_IOS_APP_ID"
fi

echo "Done."
