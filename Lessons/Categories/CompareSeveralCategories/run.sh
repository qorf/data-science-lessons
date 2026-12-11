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
#   QUORUM_LIBRARY  a standard library folder to compile against, with
#                   QUORUM_JAR. Default: none if the installed Quorum has the
#                   design system; else quorum-language/Quorum/Library, if a
#                   quorum-language checkout sits beside this repository
#   QUORUM_JAR      Quorum.jar, used with QUORUM_LIBRARY (default /Library/Quorum/Quorum.jar)
#   JAVA            java for QUORUM_LIBRARY runs (default: Quorum's own, else java)
#   RSCRIPT         default Rscript
#   PYTHON          default: the repository's .venv made by setup.sh, else python3
#   LOG_DIR         if set (the top-level run.sh sets it), each tool's output
#                   goes to LOG_DIR/Quorum.log, R.log and Python.log, and only
#                   one line saying how each went is printed
# A missing tool is reported and skipped; the other runs still happen.

cd "$(dirname "$0")" || exit 1
NAME=$(basename "$(pwd)")
ROOT=$(cd ../../.. && pwd)

DECISIONS=Library/Standard/Libraries/Compute/Statistics/Decisions
Q=${QUORUM:-quorum}
command -v "$Q" > /dev/null 2>&1 || Q=/Library/Quorum/bin/quorum

# The installed Quorum comes first. If it doesn't have the design system
# (releases up to 14.51 don't), use a quorum-language checkout beside this
# repository instead.
if [ -z "$QUORUM_LIBRARY" ]; then
    INSTALLED=
    QPATH=$(command -v "$Q" 2> /dev/null)
    if [ -n "$QPATH" ]; then
        # the quorum command is in Quorum's bin folder; follow links to it first
        while [ -L "$QPATH" ]; do
            LINK=$(readlink "$QPATH")
            case $LINK in /*) QPATH=$LINK ;; *) QPATH=$(dirname "$QPATH")/$LINK ;; esac
        done
        QHOME=$(cd "$(dirname "$QPATH")/.." 2> /dev/null && pwd)
        [ -d "$QHOME/$DECISIONS" ] && INSTALLED=1
    fi
    if [ -z "$INSTALLED" ] && [ -d "$ROOT/../quorum-language/Quorum/$DECISIONS" ]; then
        QUORUM_LIBRARY=$(cd "$ROOT/../quorum-language/Quorum/Library" && pwd)
    fi
fi

# Builds and runs the Quorum program whose files are in folder $1, in a new
# temporary folder with the lesson's data, then deletes that folder. Fails if
# the program doesn't build or stops with an error.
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
            if [ -f Run/Default.jar ]; then
                "$JAVA" -jar Run/Default.jar
            else
                echo "This program did not build:"
                cat build.txt
                exit 1
            fi
        else
            if command -v "$Q" > /dev/null 2>&1; then
                "$Q" -run $FILES > output.txt 2>&1
                STATUS=$?
                cat output.txt
                if grep -q "Libraries.Compute.Statistics.Decisions" output.txt; then
                    echo
                    echo "This Quorum doesn't have the design system yet. Install a newer Quorum, put a"
                    echo "quorum-language checkout beside this repository, or set QUORUM_LIBRARY (see README.md)."
                    exit 1
                fi
                grep -q "did not compile" output.txt && exit 1
                exit $STATUS
            else
                echo "Quorum not found: install it (https://quorumlanguage.com), or set QUORUM."
                exit 1
            fi
        fi
    )
    STATUS=$?
    rm -rf "$WORK"
    return $STATUS
}

run_all_quorum() {
    FAILED=
    if [ -n "$QUORUM_LIBRARY" ]; then
        echo "(built with ${QUORUM_JAR:-/Library/Quorum/Quorum.jar} against the library in $QUORUM_LIBRARY)"
    else
        echo "(built with the installed Quorum: $(command -v "$Q"))"
    fi
    run_quorum SourceCode || FAILED=1
    # a listener lesson's second program, which has its own Main
    if [ -d ListenerProgram ]; then
        echo
        echo "===== Quorum: the listener program ====="
        run_quorum ListenerProgram || FAILED=1
    fi
    [ -z "$FAILED" ]
}

run_r() {
    R=${RSCRIPT:-Rscript}
    if command -v "$R" > /dev/null 2>&1; then "$R" "$NAME.R"; else echo "Rscript not found: run setup.sh, or set RSCRIPT."; return 1; fi
}

run_python() {
    PY=${PYTHON:-}
    if [ -z "$PY" ]; then
        if [ -x "$ROOT/.venv/bin/python" ]; then PY="$ROOT/.venv/bin/python"; else PY=python3; fi
    fi
    if command -v "$PY" > /dev/null 2>&1; then "$PY" "$NAME.py"; else echo "Python not found: run setup.sh, or set PYTHON."; return 1; fi
}

if [ -n "$LOG_DIR" ]; then
    mkdir -p "$LOG_DIR"
    if run_all_quorum > "$LOG_DIR/Quorum.log" 2>&1; then Q=ok; else Q=FAILED; fi
    if run_r > "$LOG_DIR/R.log" 2>&1; then R=ok; else R=FAILED; fi
    if run_python > "$LOG_DIR/Python.log" 2>&1; then P=ok; else P=FAILED; fi
    echo "Quorum $Q, R $R, Python $P"
    [ "$Q$R$P" = okokok ]
else
    echo "===== Quorum ====="
    run_all_quorum
    echo
    echo "===== R ====="
    run_r
    echo
    echo "===== Python ====="
    run_python
fi
