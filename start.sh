#!/bin/sh
set -eu

cd /opt/MTProxy/objs/bin

if [ -z "${SECRET:-}" ]; then
  echo "ERROR: Variable SECRET is empty"
  exit 1
fi

LISTEN_PORT="${LISTEN_PORT:-8443}"
WORKERS="${WORKERS:-1}"

curl -s https://core.telegram.org/getProxySecret -o proxy-secret
curl -s https://core.telegram.org/getProxyConfig -o proxy-multi.conf

exec ./mtproto-proxy \
  -u nobody \
  -p 8888 \
  -H "$LISTEN_PORT" \
  -S "$SECRET" \
  --aes-pwd proxy-secret proxy-multi.conf \
  -M "$WORKERS"
