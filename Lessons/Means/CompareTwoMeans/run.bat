@echo off
rem Runs this lesson's analysis three ways on Windows: Quorum (SourceCode\Main.quorum,
rem then ListenerProgram\ if the lesson has one), R (<Lesson>.R) and Python (<Lesson>.py),
rem one after another, so their numbers can be compared by eye. The same script is in
rem every lesson folder; the lesson's name is the folder's name. Run setup.bat (at the
rem top of the repository) once first. Double-click it, or from a command prompt:
rem
rem     run.bat
rem
rem Settings, through environment variables (set NAME=value before running):
rem   QUORUM          the quorum command (default: quorum, found on the PATH)
rem   QUORUM_LIBRARY  a standard library folder to compile against, with
rem                   QUORUM_JAR. Default: none if the installed Quorum has the
rem                   design system; else quorum-language\Quorum\Library, if a
rem                   quorum-language checkout sits beside this repository
rem   QUORUM_JAR      the full path of Quorum.jar, used with QUORUM_LIBRARY
rem                   (default: the installed Quorum's)
rem   JAVA            java for QUORUM_LIBRARY runs (default: the installed
rem                   Quorum's, else java on the PATH)
rem   RSCRIPT         Rscript (default: Rscript on the PATH, else the newest R
rem                   in Program Files)
rem   PYTHON          default: the repository's .venv made by setup.bat, else py -3, else python
rem   LOG_DIR         if set (the top-level run.bat sets it), each tool's output
rem                   goes to LOG_DIR\Quorum.log, R.log and Python.log, and only
rem                   one line saying how each went is printed
rem   NOPAUSE         set to anything to skip the pause at the end
rem A missing tool is reported and skipped; the other runs still happen.

setlocal
cd /d "%~dp0"
for %%I in ("%CD%") do set "NAME=%%~nxI"
for %%I in ("%CD%\..\..\..") do set "ROOT=%%~fI"

set "DECISIONS=Library\Standard\Libraries\Compute\Statistics\Decisions"
rem The installed Quorum's folder is the one above the quorum command's (its bin).
set "QHOME="
set "QBIN="
if defined QUORUM for %%I in ("%QUORUM%") do set "QBIN=%%~dpI"
if defined QBIN if exist "%QBIN%..\Quorum.jar" goto foundbin
set "QBIN="
for %%C in (quorum.cmd quorum.bat quorum.exe) do if not "%%~$PATH:C"=="" set "QBIN=%%~dp$PATH:C"
if not defined QBIN goto choose
:foundbin
pushd "%QBIN%.."
set "QHOME=%CD%"
popd

:choose
rem The installed Quorum comes first. If it doesn't have the design system
rem (releases up to 14.51 don't), use a quorum-language checkout beside this
rem repository instead.
if defined QUORUM_LIBRARY goto findjar
if defined QHOME if exist "%QHOME%\%DECISIONS%\" goto start
if not exist "%ROOT%\..\quorum-language\Quorum\%DECISIONS%\" goto start
for %%I in ("%ROOT%\..\quorum-language\Quorum\Library") do set "QUORUM_LIBRARY=%%~fI"
:findjar
if not defined QHOME goto start
if not defined QUORUM_JAR if exist "%QHOME%\Quorum.jar" set "QUORUM_JAR=%QHOME%\Quorum.jar"
if not defined JAVA if exist "%QHOME%\Java\jdk\bin\java.exe" set "JAVA=%QHOME%\Java\jdk\bin\java.exe"

:start
set "QSTATUS=ok"
set "RSTATUS=ok"
set "PSTATUS=ok"
if defined LOG_DIR goto logged

echo ===== Quorum =====
call :allquorum
echo.
echo ===== R =====
call :rscript
echo.
echo ===== Python =====
call :python
goto finish

:logged
if not exist "%LOG_DIR%\" mkdir "%LOG_DIR%"
call :allquorum > "%LOG_DIR%\Quorum.log" 2>&1
call :rscript > "%LOG_DIR%\R.log" 2>&1
call :python > "%LOG_DIR%\Python.log" 2>&1
echo Quorum %QSTATUS%, R %RSTATUS%, Python %PSTATUS%

:finish
if not defined NOPAUSE pause
endlocal
goto :eof

:allquorum
if defined QUORUM_LIBRARY echo Built with %QUORUM_JAR% against the library in %QUORUM_LIBRARY%
if not defined QUORUM_LIBRARY if defined QHOME echo Built with the installed Quorum in %QHOME%
call :runquorum SourceCode
rem a listener lesson's second program, which has its own Main
if not exist "ListenerProgram\Main.quorum" goto :eof
echo.
echo ===== Quorum: the listener program =====
call :runquorum ListenerProgram
goto :eof

:rscript
if defined RSCRIPT goto runr
set "RSCRIPT=Rscript"
where Rscript >nul 2>nul
if not errorlevel 1 goto runr
for /d %%D in ("%ProgramFiles%\R\R-*") do if exist "%%D\bin\Rscript.exe" set "RSCRIPT=%%D\bin\Rscript.exe"
:runr
call "%RSCRIPT%" "%NAME%.R"
if errorlevel 1 set "RSTATUS=FAILED"
if errorlevel 9009 echo Rscript not found: run setup.bat, or set RSCRIPT.
goto :eof

:python
if defined PYTHON goto runpython
set "PYTHON=python"
where py >nul 2>nul
if not errorlevel 1 set "PYTHON=py -3"
if exist "%ROOT%\.venv\Scripts\python.exe" set PYTHON="%ROOT%\.venv\Scripts\python.exe"
:runpython
call %PYTHON% "%NAME%.py"
if errorlevel 1 set "PSTATUS=FAILED"
if errorlevel 9009 echo Python not found: run setup.bat, or set PYTHON.
goto :eof

rem Builds and runs the Quorum program whose files are in folder %1, in a new
rem temporary folder with the lesson's data, then deletes that folder.
:runquorum
set "WORK=%TEMP%\%NAME%-%RANDOM%%RANDOM%"
mkdir "%WORK%"
copy /y "%~1\*.quorum" "%WORK%\" >nul
copy /y "*.csv" "%WORK%\" >nul
pushd "%WORK%"
rem the first file named is the program's starting point, so Main.quorum goes first
set "FILES=Main.quorum"
for %%Q in (*.quorum) do if /i not "%%Q"=="Main.quorum" call set "FILES=%%FILES%% %%Q"
if defined QUORUM_LIBRARY goto library
if not defined QUORUM set "QUORUM=quorum"
call "%QUORUM%" -run %FILES% > output.txt 2>&1
if errorlevel 1 set "QSTATUS=FAILED"
if errorlevel 9009 echo Quorum not found: install it from quorumlanguage.com, or set QUORUM.
type output.txt
find "did not compile" output.txt >nul
if not errorlevel 1 set "QSTATUS=FAILED"
find "Libraries.Compute.Statistics.Decisions" output.txt >nul
if errorlevel 1 goto quorumdone
echo.
echo This Quorum doesn't have the design system yet. Install a newer Quorum, put a
echo quorum-language checkout beside this repository, or set QUORUM_LIBRARY and QUORUM_JAR, as README.md says.
goto quorumdone

:library
if not defined QUORUM_JAR echo QUORUM_LIBRARY needs QUORUM_JAR, the full path of Quorum.jar.
if not defined QUORUM_JAR set "QSTATUS=FAILED"
if not defined QUORUM_JAR goto quorumdone
if not defined JAVA set "JAVA=java"
"%JAVA%" -jar "%QUORUM_JAR%" -library "%QUORUM_LIBRARY%" %FILES% > build.txt 2>&1
rem the folder is new, so the jar exists only if this build succeeded
if not exist Run\Default.jar goto buildfailed
"%JAVA%" -jar Run\Default.jar
if errorlevel 1 set "QSTATUS=FAILED"
goto quorumdone

:buildfailed
echo This program did not build:
type build.txt
set "QSTATUS=FAILED"

:quorumdone
popd
rmdir /s /q "%WORK%"
goto :eof
