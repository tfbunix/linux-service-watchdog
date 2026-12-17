#!/bin/bash
cd "$(dirname "$0")"
today=$(date +%F)
errors=$(journalctl --since today -p err -q --no-pager | wc -l)
failed=$(journalctl --since today -p err -q --no-pager | grep -ci failed)
warnings=$(journalctl --since today -p 4..4 -q --no-pager | wc -l)
summary="log-summary-$today.txt"
{
echo "Log summary: $today"
echo "Errors: $errors"
echo "Failed: $failed"
echo "Warnings: $warnings"
} > "$summary"
cat "$summary"
