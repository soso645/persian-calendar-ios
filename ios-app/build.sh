#!/bin/sh
# Build/test helper.
# Usage: ./build.sh [build|test]   (default: build)
set -e
cd "$(dirname "$0")"

. ./scripts/find-xcode.sh

DEVICE="${DEVICE:-iPhone 17}"
DERIVED_DATA_PATH="${DERIVED_DATA_PATH:-$PWD/build/DerivedData}"

exec xcodebuild -scheme PersianCalendar \
  -destination "platform=iOS Simulator,name=$DEVICE" \
  -derivedDataPath "$DERIVED_DATA_PATH" \
  "${1:-build}"
