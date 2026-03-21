#!/bin/bash

set -e

source dev-container-features-test-lib

check "node available" node --version
check "npm available" npm --version
check "typescript not installed by default" bash -c "! command -v tsc >/dev/null 2>&1"

reportResults