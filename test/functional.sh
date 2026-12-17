#!/bin/bash

set -exuo pipefail

workdir=$(pwd)
# for tests that need terser-under-test path and @terser/require-terser
export TERSER_PATH="$workdir"

# build terser
npm run build -- --configTest

# grab the functional tests
# pinned to the terser-functional-tests commit that was HEAD when terser 4.8.1
# was released (2022-07-13); later HEAD targets terser 5 / node 16
rm -rf terser-functional-tests
git clone https://github.com/terser/terser-functional-tests terser-functional-tests
cd terser-functional-tests
git checkout 7e44745883a4c4f6f739aa7fc414468b6f3898a8

# install packages and link terser in (can't npm link .., it crashes)
npm ci
(cd node_modules && rm -rf terser && ln -s ../.. terser)

npm t
