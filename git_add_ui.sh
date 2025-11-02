#!/usr/bin/env bash
lines=$(cat Polyfill.toc |grep ^wow-ui-source|sed "s/\\\\/\\//g")
# echo $lines
for file in $lines; do
  git add $file
  # echo "the next file is $file"
done
