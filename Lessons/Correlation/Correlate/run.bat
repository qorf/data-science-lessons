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
rem   QUORUM_LIBRARY  a standard library folder to compile against, such as
rem                   quorum-language\Quorum\Library; needs QUORUM_JAR too
rem   QUORUM_JAR      the full path of Quorum.jar, used with QUORUM_LIBRARY
rem   JAVA            java for QUORUM_LIBRARY runs (default: java on the PATH)
rem   RSCRIPT         Rscript (default: Rscript on the PATH, else the newest R
rem                   in Program Files)
rem   PYTHON          default: the repository's .venv made by setup.bat, else py -3, else python
rem   NOPAUSE         set to anything to skip the pause at the end
rem A missing tool is reported and skipped; the other runs still happen.

setlocal
cd /d "%~dp0"
for %%I in ("%CD%") do set "NAME=%%~nxI"
for %%I in ("%CD%\..\..\..") do set "ROOT=%%~fI"

echo ===== Quorum =====
call :runquorum SourceCode
rem a listener lesson's second program, which has its own Main
if not exist "ListenerProgram\Main.quorum" goto rscript
echo.
echo ===== Quorum: the listener program =====
call :runquorum ListenerProgram

:rscript
echo.
echo ===== R =====
if defined RSCRIPT goto runr
set "RSCRIPT=Rscript"
where Rscript >nul 2>nul
if not errorlevel 1 goto runr
for /d %%D in ("%ProgramFiles%\R\R-*") do if exist "%%D\bin\Rscript.exe" set "RSCRIPT=%%D\bin\Rscript.exe"
:runr
call "%RSCRIPT%" "%NAME%.R"
if errorlevel 9009 echo Rscript not found: run setup.bat, or set RSCRIPT.

echo.
echo ===== Python =====
if defined PYTHON goto runpython
set "PYTHON=python"
where py >nul 2>nul
if not errorlevel 1 set "PYTHON=py -3"
if exist "%ROOT%\.venv\Scripts\python.exe" set PYTHON="%ROOT%\.venv\Scripts\python.exe"
:runpython
call %PYTHON% "%NAME%.py"
if errorlevel 9009 echo Python not found: run setup.bat, or set PYTHON.

if not defined NOPAUSE pause
endlocal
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
call "%QUORUM%" -run %FILES%
if errorlevel 9009 echo Quorum not found: install it (https://quorumlanguage.com), or set QUORUM.
goto quorumdone

:library
if not defined QUORUM_JAR echo QUORUM_LIBRARY needs QUORUM_JAR, the full path of Quorum.jar.
if not defined QUORUM_JAR goto quorumdone
if not defined JAVA set "JAVA=java"
"%JAVA%" -jar "%QUORUM_JAR%" -library "%QUORUM_LIBRARY%" %FILES% > build.txt 2>&1
rem the folder is new, so the jar exists only if this build succeeded
if not exist Run\Default.jar goto buildfailed
"%JAVA%" -jar Run\Default.jar
goto quorumdone

:buildfailed
type build.txt

:quorumdone
popd
rmdir /s /q "%WORK%"
goto :eof
