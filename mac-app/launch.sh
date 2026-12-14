#!/bin/bash
set -e
resources="$(cd "$(dirname "$0")/../Resources" && pwd)"
support="$HOME/Library/Application Support/FM1 Mac"
mkdir -p "$support"
cd "$support"
exec "$resources/fm1-live" --fwsc "$resources/mvave-v15.fwsc" --mhz 100 --flash "$support/v15-flash.bin"
