#!/bin/sh
set -eu

: "${TB_TOKEN:?Set TB_TOKEN before starting the container}"

exec /usr/local/bin/power-tag "$TB_TOKEN"