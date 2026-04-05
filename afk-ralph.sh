#!/usr/bin/env bash
# afk-ralph.sh — Run the Ralph loop until all tasks are complete or max iterations reached.
# Usage: ./afk-ralph.sh [max_iterations]

set -euo pipefail
cd "$(dirname "$0")"

MAX_ITERATIONS="${1:-30}"
ITERATION=0

echo "=== Starting Ralph loop (max $MAX_ITERATIONS iterations) ==="

while [ "$ITERATION" -lt "$MAX_ITERATIONS" ]; do
    ITERATION=$((ITERATION + 1))
    echo ""
    echo "=== Iteration $ITERATION / $MAX_ITERATIONS — $(date) ==="
    echo ""

    OUTPUT=$(./ralph-once.sh 2>&1) || true
    echo "$OUTPUT"

    if echo "$OUTPUT" | grep -q '<promise>COMPLETE</promise>'; then
        echo ""
        echo "=== All tasks complete after $ITERATION iteration(s)! ==="
        exit 0
    fi

    echo ""
    echo "=== Iteration $ITERATION done, continuing... ==="
done

echo ""
echo "=== Reached max iterations ($MAX_ITERATIONS). Check progress.txt for status. ==="
exit 1
