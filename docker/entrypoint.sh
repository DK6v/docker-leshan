#!/bin/sh
set -e

LESHAN_BOOTSTRAP=$(echo "${LESHAN_BOOTSTRAP:-false}" | tr '[:upper:]' '[:lower:]')

case "${LESHAN_BOOTSTRAP}" in
    true|yes|on|1) TYPE=bsserver;;
esac

set -- java -jar leshan-${TYPE:-server}.jar "$@"

echo "RUN: $@"
exec "$@"
