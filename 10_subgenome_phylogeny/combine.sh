#!/usr/bin/env bash
set -euo pipefail

# Pool archived chromosome partitions.
awk 'NF {print}' archived/Chr{1..10}.nwk > combined.nwk
java -jar astral.5.7.8.jar -i combined.nwk -o combined.astral.tre
