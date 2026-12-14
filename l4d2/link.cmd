@echo off
setlocal
set "game=%ProgramFiles(x86)%\Steam\steamapps\common\Left 4 Dead 2"

call :link "launch.cmd" || exit /b 1
call :link "left4dead2\cfg\lega" /d || exit /b 1
call :link "left4dead2\cfg\video.txt" || exit /b 1
exit /b 0

:link
set "source=%~dp0game\%~1"
set "link=%game%\%~1"
if not exist "%source%" exit /b 1

set "attributes=l-d"
if "%~2"=="/d" set "attributes=ld"
dir /b /a:%attributes% "%link%*" 2>nul | findstr /i /l /x "%~nx1" >nul || (
    mklink %2 "%link%" "%source%" || exit /b 1
    exit /b 0
)

dir /a:%attributes% "%link%*" | find /i " %~nx1 [%source%]" >nul && exit /b 0
mklink %2 "%link%.new" "%source%" || exit /b 1
if "%~2"=="/d" rmdir "%link%" || exit /b 1
move /y "%link%.new" "%link%"
