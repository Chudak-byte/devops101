#!/bin/bash
set -euo pipefail
while true; do
    echo "heartbeat $(date -Is) pid=$$ user=$(id -un)"
    sleep 10
done