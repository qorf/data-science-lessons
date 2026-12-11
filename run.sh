#!/bin/sh
# Runs every lesson: each lesson's own run.sh (Quorum, then R, then Python),
# one lesson after another. Run setup.sh once first.
#
#   ./run.sh                  every lesson
#   ./run.sh Means            one family
#   ./run.sh Means/CompareTwoMeans Ranks
#                             chosen families and lessons
#
# The output goes to files, not the screen: Output/<Family>/<Lesson>/ gets
# Quorum.log, R.log and Python.log for each lesson run. The screen shows one
# line a lesson, as it finishes, saying how each tool went.
#
# Each Quorum build takes about a minute, so every lesson takes an hour or
# more. The settings in a lesson's run.sh (QUORUM, QUORUM_LIBRARY, RSCRIPT,
# PYTHON and others) pass through to it. A lesson that fails is reported and
# the rest still run.

cd "$(dirname "$0")" || exit 1
TOP=$(pwd)
[ $# -eq 0 ] && set -- Lessons/*/*/
COUNT=0
FAILURES=0
for CHOICE in "$@"; do
    CHOICE=${CHOICE#Lessons/}
    CHOICE=${CHOICE%/}
    if [ -f "Lessons/$CHOICE/run.sh" ]; then FOLDERS="Lessons/$CHOICE"; else FOLDERS=$(ls -d Lessons/"$CHOICE"/*/ 2> /dev/null); fi
    [ -n "$FOLDERS" ] || { echo "No lesson or family named $CHOICE"; continue; }
    for FOLDER in $FOLDERS; do
        FOLDER=${FOLDER%/}
        LESSON=${FOLDER#Lessons/}
        COUNT=$((COUNT + 1))
        printf '%s: ' "$LESSON"
        rm -rf "Output/$LESSON"
        LOG_DIR="$TOP/Output/$LESSON" "$FOLDER/run.sh" || FAILURES=$((FAILURES + 1))
    done
done
echo
echo "Ran $COUNT lessons; $FAILURES had a failure. The logs are in Output/."
