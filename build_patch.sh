#!/usr/bin/env bash
docker build -f Dockerfile_ui_diff -o "type=local,dest=wow-ui-source" .