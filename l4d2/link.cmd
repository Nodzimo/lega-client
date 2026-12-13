@echo off
setlocal
set "game=%ProgramFiles(x86)%\Steam\steamapps\common\Left 4 Dead 2"

call :link "launch.cmd" || exit /b 1
exit /b 0

:link
set "source=%~dp0game\%~1"
set "link=%game%\%~1"
if not exist "%source%" exit /b 1

dir /a:l-d "%link%" >nul 2>&1 || (
    mklink "%link%" "%source%" || exit /b 1
    exit /b 0
)

dir /a:l-d "%link%" | find /i "[%source%]" >nul && exit /b 0
mklink "%link%.new" "%source%" || exit /b 1
move /y "%link%.new" "%link%"
