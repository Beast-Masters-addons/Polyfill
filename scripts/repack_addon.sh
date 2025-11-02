#!/usr/bin/env bash
docker build . -t packager
docker run --rm -v ./output:/app/build packager $@
