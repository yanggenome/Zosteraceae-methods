#!/usr/bin/env bash
set -euo pipefail

# ASTRAL 5.7.8 | input trees and output tree
java -jar astral.5.7.8.jar -i "$1" -o "$2"
