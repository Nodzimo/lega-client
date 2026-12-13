@echo off
setlocal
set "game=%ProgramFiles(x86)%\Steam\steamapps\common\Left 4 Dead 2"
set "privateConfig=left4dead2\cfg\private.cfg"

call :link "launch.cmd" || exit /b 1
call :link "left4dead2\cfg\autoexec.cfg" || exit /b 1
call :link "left4dead2\cfg\default.cfg" || exit /b 1
call :link "left4dead2\cfg\stock.cfg" || exit /b 1
if exist "%~dp0game\%privateConfig%" call :link "%privateConfig%" || exit /b 1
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
