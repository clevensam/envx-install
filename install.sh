#!/bin/sh
set -eu

REPO="clevensam/envx-cli"

case "$(uname -s)" in
  Linux)  OS=linux ;;
  Darwin) OS=darwin ;;
  *)
    echo "Unsupported OS: $(uname -s)" >&2
    exit 1
    ;;
esac

case "$(uname -m)" in
  x86_64)  ARCH=amd64 ;;
  aarch64) ARCH=arm64 ;;
  arm64)   ARCH=arm64 ;;
  *)
    echo "Unsupported architecture: $(uname -m)" >&2
    exit 1
    ;;
esac

URL="https://github.com/${REPO}/releases/latest/download/envx_${OS}_${ARCH}.tar.gz"

echo "Downloading envx for ${OS}/${ARCH}..."
if ! curl -fsSL "$URL" -o /tmp/envx.tar.gz; then
  echo "Download failed. Visit https://github.com/${REPO}/releases to see available releases." >&2
  exit 1
fi

tar xzf /tmp/envx.tar.gz -C /tmp
sudo mv /tmp/envx /usr/local/bin/envx
rm -f /tmp/envx.tar.gz

echo "Installed to /usr/local/bin/envx"
envx --help
