#!/bin/bash

set -e

source dev-container-features-test-lib

check "typescript installed" bash -c "tsc --version"
check "eslint installed" bash -c "eslint --version"
check "typescript listed globally" bash -c "npm list -g --depth=0 | grep 'typescript@'"
check "eslint listed globally" bash -c "npm list -g --depth=0 | grep 'eslint@'"

reportResults