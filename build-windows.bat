@echo off
setlocal DisableDelayedExpansion

set "BUILD_JAVA_HOME="
if defined JAVA21_HOME call :check_jdk "%JAVA21_HOME%"
if defined JAVA_HOME call :check_jdk "%JAVA_HOME%"
if not defined BUILD_JAVA_HOME if defined ProgramFiles (
    for /f "delims=" %%D in ('dir /b /ad "%ProgramFiles%\Eclipse Adoptium\jdk-21*" 2^>nul') do (
        call :check_jdk "%ProgramFiles%\Eclipse Adoptium\%%D"
    )
)
if not defined BUILD_JAVA_HOME (
    for /f "delims=" %%J in ('where.exe javac.exe 2^>nul') do call :check_jdk "%%~dpJ.."
)

if not defined BUILD_JAVA_HOME (
    echo A Java 21 JDK is required to build Master Battle Arts.
    echo Install it with: winget install --id EclipseAdoptium.Temurin.21.JDK --exact
    echo Then open a new Command Prompt and run build-windows.bat again.
    echo For a custom install, set JAVA21_HOME to the JDK folder containing bin.
    exit /b 1
)

set "JAVA_HOME=%BUILD_JAVA_HOME%"
echo Using Java 21 from "%JAVA_HOME%"
pushd "%~dp0" || exit /b 1
call "%~dp0gradlew.bat" "-Dorg.gradle.java.home=%JAVA_HOME%" build %*
set "BUILD_EXIT_CODE=%ERRORLEVEL%"
popd
exit /b %BUILD_EXIT_CODE%

:check_jdk
if defined BUILD_JAVA_HOME exit /b 0
if not exist "%~1\bin\java.exe" exit /b 0
if not exist "%~1\bin\javac.exe" exit /b 0
if not exist "%~1\release" exit /b 0
for /f "usebackq tokens=1,* delims==" %%A in ("%~1\release") do (
    if "%%A"=="JAVA_VERSION" for /f "tokens=1 delims=.-+" %%V in ("%%~B") do (
        if "%%V"=="21" set "BUILD_JAVA_HOME=%~f1"
    )
)
exit /b 0
