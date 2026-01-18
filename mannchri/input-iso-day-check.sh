#!/usr/bin/env bash

set -euo pipefail

# Ensure exactly one argument is passed
if [[ $# -ne 1 ]]; then
    date "+%Y-%m-%d"
    # echo "Error: exactly one argument required (ISO date: YYYY-MM-DD or +%Y-%m-%d)"
    exit 0
fi

arg="$1"

# Regex for literal ISO date (YYYY-MM-DD)
iso_regex='^[0-9]{4}-[0-9]{2}-[0-9]{2}$'

# Match either YYYY-MM-DD 
if [[ "$arg" =~ $iso_regex ]]; then
    # If it is a real date, validate it with `date`
    if [[ "$arg" =~ $iso_regex ]]; then
        if ! date -d "$arg" >/dev/null 2>&1; then
            # echo "Error: invalid date (non-existent day/month)"
            date "+%Y-%m-%d"
            exit 1
        fi
    fi
    # ---- your script logic here ----
else
    # echo "Error: invalid format. Expected YYYY-MM-DD"
    date "+%Y-%m-%d"
    exit 1
fi

echo -n $1
exit 0
