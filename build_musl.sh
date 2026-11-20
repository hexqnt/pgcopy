#!/bin/bash
readonly image=clux/muslrust:nightly

docker pull "$image"
docker run -u "$(id -u):$(id -g)" \
    -v "$PWD:/volume" \
    -e CARGO_HOME=/tmp/cargo \
    --rm -t "$image" cargo build --release --locked
