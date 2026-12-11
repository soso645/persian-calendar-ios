# Sourced by build.sh, run.sh and make-ipa.sh; not meant to be run on its own.
#
# Exports DEVELOPER_DIR, trying in order: an existing $DEVELOPER_DIR,
# /Applications/Xcode.app, /Applications/Xcode-beta.app, then `xcode-select -p`.
# Exits with an error if none of them is a directory.

if [ -z "${DEVELOPER_DIR:-}" ] || [ ! -d "$DEVELOPER_DIR" ]; then
  for candidate in \
    /Applications/Xcode.app/Contents/Developer \
    /Applications/Xcode-beta.app/Contents/Developer \
    "$(xcode-select -p 2>/dev/null || true)"
  do
    if [ -n "$candidate" ] && [ -d "$candidate" ]; then
      export DEVELOPER_DIR="$candidate"
      break
    fi
  done
fi

if [ -z "${DEVELOPER_DIR:-}" ] || [ ! -d "$DEVELOPER_DIR" ]; then
  echo "Unable to find Xcode. Install Xcode or set DEVELOPER_DIR." >&2
  exit 1
fi
