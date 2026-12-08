#!/usr/bin/env bash
# Custom Nagios Plugin: check_disk_custom.sh
# Usage: ./check_disk_custom.sh -p / -w 80 -c 90
# Exit codes: 0=OK, 1=WARNING, 2=CRITICAL, 3=UNKNOWN

set -euo pipefail

MOUNT_PATH="/"
WARN_THRESHOLD=80
CRIT_THRESHOLD=90

while getopts "p:w:c:h" opt; do
  case "$opt" in
    p) MOUNT_PATH="$OPTARG" ;;
    w) WARN_THRESHOLD="$OPTARG" ;;
    c) CRIT_THRESHOLD="$OPTARG" ;;
    h)
      echo "Usage: $0 [-p mount_path] [-w warning_%] [-c critical_%]"
      exit 3
      ;;
    *)
      echo "UNKNOWN: Invalid option"
      exit 3
      ;;
  esac
done

if ! df_output=$(df -P "$MOUNT_PATH" 2>/dev/null | awk 'NR==2 {print $5}' | tr -d '%'); then
  echo "UNKNOWN: Failed to inspect mount point '$MOUNT_PATH'"
  exit 3
fi

if [[ -z "$df_output" || ! "$df_output" =~ ^[0-9]+$ ]]; then
  echo "UNKNOWN: Could not parse disk usage for '$MOUNT_PATH'"
  exit 3
fi

PERFDATA="'disk_used'=${df_output}%;${WARN_THRESHOLD};${CRIT_THRESHOLD};0;100"

if (( df_output >= CRIT_THRESHOLD )); then
  echo "CRITICAL: Disk usage on ${MOUNT_PATH} is ${df_output}% | ${PERFDATA}"
  exit 2
elif (( df_output >= WARN_THRESHOLD )); then
  echo "WARNING: Disk usage on ${MOUNT_PATH} is ${df_output}% | ${PERFDATA}"
  exit 1
else
  echo "OK: Disk usage on ${MOUNT_PATH} is ${df_output}% | ${PERFDATA}"
  exit 0
fi
