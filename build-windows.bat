@echo off
setlocal
pushd "%~dp0" || exit /b 1
call "%~dp0gradlew.bat" build %*
set "BUILD_EXIT_CODE=%ERRORLEVEL%"
popd
exit /b %BUILD_EXIT_CODE%
