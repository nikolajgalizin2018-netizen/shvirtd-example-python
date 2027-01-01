#!/usr/bin/env bash
set -euo pipefail

REPO="https://github.com/nikolajgalizin2018-netizen/shvirtd-example-python.git"
DIR=/opt/shvirtd-example-python

if [ ! -d "$DIR/.git" ]; then
  sudo mkdir -p /opt
  sudo git clone "$REPO" "$DIR"
  sudo chown -R "$USER":"$USER" "$DIR"
else
  git -C "$DIR" pull --ff-only
fi

cd "$DIR"
sudo docker compose up -d --build
sudo docker compose ps
