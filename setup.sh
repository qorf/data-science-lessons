#!/bin/sh
# Sets up a Mac (or Linux) to run the lessons: R, Python with the packages in
# requirements-Python.txt (in a .venv folder here), and the R packages in
# requirements-R.txt. Run once from anywhere:
#
#   ./setup.sh
#
# On a Mac it uses Homebrew (https://brew.sh) for R and Python. It never uses
# sudo. Quorum itself comes from its installer: https://quorumlanguage.com
# Running it again is safe; it skips what is already there.

cd "$(dirname "$0")" || exit 1
ROOT=$(pwd)

echo "== R and Python"
if command -v brew > /dev/null 2>&1; then
    command -v Rscript > /dev/null 2>&1 || brew install r
    brew list python@3 > /dev/null 2>&1 || brew list python > /dev/null 2>&1 || brew install python
    PY="$(brew --prefix)/bin/python3"
elif [ "$(uname)" = "Darwin" ]; then
    echo "Homebrew is needed. Install it with the command at https://brew.sh, then run this again."
    exit 1
else
    # Linux: install with the system's package manager first, for example
    #   sudo apt install r-base python3 python3-venv
    command -v Rscript > /dev/null 2>&1 || echo "R is missing: install it (for example: sudo apt install r-base)."
    PY=python3
fi
command -v "$PY" > /dev/null 2>&1 || { echo "Python 3 not found."; exit 1; }

echo "== Python packages, in $ROOT/.venv"
[ -x .venv/bin/python ] || "$PY" -m venv .venv || exit 1
.venv/bin/python -m pip install --upgrade pip > /dev/null
.venv/bin/python -m pip install -r requirements-Python.txt || exit 1

echo "== R packages"
if command -v Rscript > /dev/null 2>&1; then
    Rscript -e '
        wanted <- trimws(readLines("requirements-R.txt"))
        wanted <- wanted[wanted != "" & !startsWith(wanted, "#")]
        lib <- Sys.getenv("R_LIBS_USER")
        dir.create(lib, recursive = TRUE, showWarnings = FALSE)
        .libPaths(c(lib, .libPaths()))
        missing <- setdiff(wanted, rownames(installed.packages()))
        if (length(missing) > 0) install.packages(missing, lib = lib, repos = "https://cloud.r-project.org")
        cat("R packages ready:", if (length(wanted) > 0) paste(wanted, collapse = ", ") else "none needed", "\n")'
else
    echo "Rscript not found: R packages skipped."
fi

echo "== Quorum"
if command -v quorum > /dev/null 2>&1 || [ -x /Library/Quorum/bin/quorum ]; then
    echo "Quorum is installed."
else
    echo "Quorum is not installed: get it from https://quorumlanguage.com"
fi
echo
echo "Done. To run a lesson: Lessons/<Family>/<Lesson>/run.sh"
