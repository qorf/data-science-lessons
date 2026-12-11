#!/bin/sh
# Runs this lesson's analysis three ways: Quorum (SourceCode/Main.quorum, then
# ListenerProgram/ if the lesson has one),
# R (<Lesson>.R) and Python (<Lesson>.py), one after another, so their
# numbers can be compared by eye. The same script is in every lesson folder;
# the lesson's name is the folder's name. Run ../../../setup.sh once first.
#
#   ./run.sh
#
# Settings, through environment variables:
#   QUORUM          the quorum command (default: quorum, or /Library/Quorum/bin/quorum)
#   QUORUM_LIBRARY  a standard library folder to compile against, such as
#                   quorum-language/Quorum/Library; uses QUORUM_JAR
#   QUORUM_JAR      Quorum.jar, used with QUORUM_LIBRARY (default /Library/Quorum/Quorum.jar)
#   JAVA            java for QUORUM_LIBRARY runs (default: Quorum's own, else java)
#   RSCRIPT         default Rscript
#   PYTHON          default: the repository's .venv made by setup.sh, else python3
# A missing tool is reported and skipped; the other runs still happen.

cd "$(dirname "$0")" || exit 1
NAME=$(basename "$(pwd)")
ROOT=$(cd ../../.. && pwd)

# Builds and runs the Quorum program whose files are in folder $1, in a new
# temporary folder with the lesson's data, then deletes that folder.
run_quorum() {
    WORK=$(mktemp -d "${TMPDIR:-/tmp}/$NAME.XXXXXX")
    cp "$1"/*.quorum ./*.csv "$WORK/"
    (
        cd "$WORK" || exit 1
        # the first file named is the program's starting point, so Main.quorum goes first
        FILES=Main.quorum
        for F in *.quorum; do [ "$F" = Main.quorum ] || FILES="$FILES $F"; done
        if [ -n "$QUORUM_LIBRARY" ]; then
            JAR=${QUORUM_JAR:-/Library/Quorum/Quorum.jar}
            if [ -z "$JAVA" ]; then
                if [ -x /Library/Quorum/Java/jdk/Contents/Home/bin/java ]; then JAVA=/Library/Quorum/Java/jdk/Contents/Home/bin/java; else JAVA=java; fi
            fi
            # the folder is new, so the jar exists only if this build succeeded
            "$JAVA" -jar "$JAR" -library "$QUORUM_LIBRARY" $FILES > build.txt 2>&1
            if [ -f Run/Default.jar ]; then "$JAVA" -jar Run/Default.jar; else cat build.txt; fi
        else
            Q=${QUORUM:-quorum}
            command -v "$Q" > /dev/null 2>&1 || Q=/Library/Quorum/bin/quorum
            if command -v "$Q" > /dev/null 2>&1; then
                "$Q" -run $FILES
            else
                echo "Quorum not found: install it (https://quorumlanguage.com), or set QUORUM."
            fi
        fi
    )
    rm -rf "$WORK"
}

echo "===== Quorum ====="
run_quorum SourceCode
# a listener lesson's second program, which has its own Main
if [ -d ListenerProgram ]; then
    echo
    echo "===== Quorum: the listener program ====="
    run_quorum ListenerProgram
fi

echo
echo "===== R ====="
R=${RSCRIPT:-Rscript}
if command -v "$R" > /dev/null 2>&1; then "$R" "$NAME.R"; else echo "Rscript not found: run setup.sh, or set RSCRIPT."; fi

echo
echo "===== Python ====="
PY=${PYTHON:-}
if [ -z "$PY" ]; then
    if [ -x "$ROOT/.venv/bin/python" ]; then PY="$ROOT/.venv/bin/python"; else PY=python3; fi
fi
if command -v "$PY" > /dev/null 2>&1; then "$PY" "$NAME.py"; else echo "Python not found: run setup.sh, or set PYTHON."; fi
