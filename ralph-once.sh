#!/usr/bin/env bash
# ralph-once.sh — Run one iteration of the Ralph loop for trip planning.
# Usage: ./ralph-once.sh

set -euo pipefail
cd "$(dirname "$0")"

claude -p --permission-mode acceptEdits "$(cat <<'PROMPT'
You are a trip planner working through a Ralph loop.

## Your PRD
Read trip-master.md — this is the full specification of what needs to be planned.

## Your progress tracker
Read progress.txt — this tells you what has been done and what remains.

## Your reviewer
Read trip-review.md — after completing a task, review your work against these criteria.

## Instructions
1. Read progress.txt to see what's already done and what's next.
2. Pick the NEXT incomplete task from the remaining list.
3. Use the Web tool to research real, current information. Save fetched content to the /references/ subfolder.
4. Do the work — update or create the trip plan in trip-plan.md with detailed, factual content.
5. After finishing, self-review your changes using the criteria in trip-review.md. Fix any high/medium issues you find.
6. Update progress.txt: move the completed task to "Completed Tasks" and check it off.
7. If ALL tasks are done, output exactly: <promise>COMPLETE</promise>

Important:
- Only do ONE task per iteration.
- Be factual — use web searches for prices, schedules, and distances.
- Save web references to the references/ subfolder as markdown files.
- Always update progress.txt at the end.
PROMPT
)"
