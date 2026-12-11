@echo off
rem Runs every lesson: each lesson's own run.bat (Quorum, then R, then Python),
rem one lesson after another. Run setup.bat once first.
rem
rem     run.bat                         every lesson
rem     run.bat Means                   one family
rem     run.bat Means\CompareTwoMeans Ranks
rem                                     chosen families and lessons
rem
rem The output goes to files, not the screen: Output\<Family>\<Lesson>\ gets
rem Quorum.log, R.log and Python.log for each lesson run. The screen shows one
rem line a lesson, as it finishes, saying how each tool went.
rem
rem Each Quorum build takes about a minute, so every lesson takes an hour or
rem more. The settings in a lesson's run.bat (QUORUM, QUORUM_LIBRARY, QUORUM_JAR,
rem RSCRIPT, PYTHON and others) pass through to it. A lesson that fails is
rem reported and the rest still run.

setlocal
cd /d "%~dp0"
set "TOP=%CD%"
set "KEEPPAUSE=%NOPAUSE%"
rem the lessons don't pause; this script pauses once, at the end
set "NOPAUSE=1"
if "%~1"=="" goto everything

:nextchoice
if "%~1"=="" goto done
set "CHOICE=%~1"
set "CHOICE=%CHOICE:/=\%"
call :choose "%CHOICE%"
shift
goto nextchoice

:everything
for /d %%A in (Lessons\*) do call :family "%%A"

:done
echo.
echo Done. The logs are in Output\.
if not defined KEEPPAUSE pause
endlocal
goto :eof

rem a lesson's folder, or a family's
:choose
if exist "Lessons\%~1\run.bat" goto chooselesson
if exist "Lessons\%~1\" goto choosefamily
echo No lesson or family named %~1
goto :eof
:chooselesson
call :lesson "Lessons\%~1"
goto :eof
:choosefamily
call :family "Lessons\%~1"
goto :eof

:family
for /d %%B in (%~1\*) do call :maybelesson "%%B"
goto :eof

:maybelesson
if not exist "%~1\run.bat" goto :eof
call :lesson "%~1"
goto :eof

:lesson
set "LESSON=%~1"
set "LESSON=%LESSON:~8%"
<nul set /p "=%LESSON%: "
if exist "Output\%LESSON%\" rmdir /s /q "Output\%LESSON%"
set "LOG_DIR=%TOP%\Output\%LESSON%"
call "%TOP%\%~1\run.bat"
cd /d "%TOP%"
goto :eof
