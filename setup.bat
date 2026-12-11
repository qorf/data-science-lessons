@echo off
rem Sets up Windows to run the lessons: R and Python (through winget, which
rem comes with Windows 10 and 11), Python's packages from requirements-Python.txt in a
rem .venv folder here, and the R packages in requirements-R.txt.
rem Double-click it, or run setup.bat from a command prompt.
rem Quorum itself comes from its installer: https://quorumlanguage.com
rem Running it again is safe; it skips what is already there.

setlocal
cd /d "%~dp0"

echo == R and Python
where winget >nul 2>nul
if errorlevel 1 echo winget not found: install R from https://cran.r-project.org and Python from https://www.python.org, then run this again.
if errorlevel 1 goto findr

call :findrscript
if not defined RSCRIPT winget install --id RProject.R -e
where py >nul 2>nul
if errorlevel 1 winget install --id Python.Python.3.13 -e

:findr
call :findrscript

echo == Python packages, in %CD%\.venv
set "PY=py -3"
where py >nul 2>nul
if errorlevel 1 set "PY=python"
if not exist ".venv\Scripts\python.exe" %PY% -m venv .venv
if not exist ".venv\Scripts\python.exe" echo Could not make .venv: is Python installed? Open a new command prompt and run this again.
if not exist ".venv\Scripts\python.exe" goto rpackages
".venv\Scripts\python.exe" -m pip install --upgrade pip >nul
".venv\Scripts\python.exe" -m pip install -r requirements-Python.txt

:rpackages
echo == R packages
if not defined RSCRIPT echo Rscript not found: R packages skipped. Open a new command prompt and run this again.
if not defined RSCRIPT goto quorum
"%RSCRIPT%" -e "wanted <- trimws(readLines('requirements-R.txt')); wanted <- wanted[wanted != '' & !startsWith(wanted, '#')]; lib <- Sys.getenv('R_LIBS_USER'); dir.create(lib, recursive = TRUE, showWarnings = FALSE); .libPaths(c(lib, .libPaths())); missing <- setdiff(wanted, rownames(installed.packages())); if (length(missing) > 0) install.packages(missing, lib = lib, repos = 'https://cloud.r-project.org'); cat('R packages ready:', if (length(wanted) > 0) paste(wanted, collapse = ', ') else 'none needed', '\n')"

:quorum
echo == Quorum
where quorum >nul 2>nul
if errorlevel 1 echo Quorum is not on the PATH: if it isn't installed, get it from https://quorumlanguage.com
if not errorlevel 1 echo Quorum is installed.
echo.
echo Done. To run a lesson: Lessons\^<Family^>\^<Lesson^>\run.bat
if not defined NOPAUSE pause
endlocal
goto :eof

:findrscript
set "RSCRIPT="
for /f "delims=" %%R in ('where Rscript 2^>nul') do if not defined RSCRIPT set "RSCRIPT=%%R"
if defined RSCRIPT goto :eof
for /d %%D in ("%ProgramFiles%\R\R-*") do if exist "%%D\bin\Rscript.exe" set "RSCRIPT=%%D\bin\Rscript.exe"
goto :eof
