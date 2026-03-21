#!/bin/bash

set -e

source dev-container-features-test-lib

check "typescript installed" bash -c "tsc --version"
check "npm-check-updates installed" bash -c "ncu --version"
check "typescript listed globally" bash -c "npm list -g --depth=0 | grep 'typescript@'"
check "npm-check-updates listed globally" bash -c "npm list -g --depth=0 | grep 'npm-check-updates@'"

reportResults