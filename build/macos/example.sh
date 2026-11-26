#!/bin/bash
set -e
exec python main.py run AlterCast --userdata-dir /data/ --no-cuda
