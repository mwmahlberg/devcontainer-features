#!/bin/sh
set -e

echo "Activating feature 'npm-packages'"

if ! command -v npm >/dev/null 2>&1; then
    echo "npm was not found. Ensure the Node.js feature is installed before npm-packages runs."
    exit 1
fi

PACKAGES=${PACKAGES:-}

if [ -z "$PACKAGES" ]; then
    echo "No global npm packages requested."
    exit 0
fi

NORMALIZED_PACKAGES=$(printf '%s' "$PACKAGES" | tr ',\n\t' '   ' | xargs)

if [ -z "$NORMALIZED_PACKAGES" ]; then
    echo "No global npm packages requested after normalization."
    exit 0
fi

echo "Installing global npm packages: $NORMALIZED_PACKAGES"
echo "npm version: $(npm --version)"
echo "node version: $(node --version)"

set -f
set -- $NORMALIZED_PACKAGES
set +f

npm install -g "$@"