#!/bin/sh
set -eu
mkdir -p /workspace/tmp/source/etc /workspace/tmp/source/home/dr1ftee /workspace/tmp/source/var/www/site
printf "Dr1ftee
" > /workspace/tmp/source/etc/hostname
printf "sample home data
" > /workspace/tmp/source/home/dr1ftee/readme.txt
printf "sample website
" > /workspace/tmp/source/var/www/site/index.html
