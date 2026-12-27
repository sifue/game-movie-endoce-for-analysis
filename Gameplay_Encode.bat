@echo off
setlocal EnableExtensions DisableDelayedExpansion
if "%~1"=="" goto usage
set "ff=%~dp0ffmpeg.exe"
if not exist "%ff%" set "ff=ffmpeg.exe"
"%ff%" -version >nul 2>&1
if errorlevel 1 goto missing
set /a good=0,bad=0 >nul

:next
if "%~1"=="" goto done
echo.
echo Input: "%~f1"
set "src=%~f1"
if not exist "%~f1" goto failed
if exist "%~f1\" goto failed
set "base=%~dpn1_analysis"
set "out=%base%"
set /a num=1 >nul

:check
if not exist "%out%" goto create
set /a num+=1 >nul
set "out=%base%_%num%"
goto check

:create
mkdir "%out%" || goto failed
echo Output: "%out%"
pushd "%out%" || goto failed
"%ff%" -hide_banner -nostdin -n -i "%src%" -map 0:V:0 -map 0:a:0? -vf "fps=15,scale=-2:720" -c:v libx264 -pix_fmt yuv420p -preset fast -crf 28 -c:a aac -ac 2 -b:a 64k -force_key_frames "expr:gte(t,n_forced*600)" -f segment -segment_time 600 -reset_timestamps 1 -segment_format_options movflags=+faststart "part%%02d.mp4"
set "rc=%errorlevel%"
if not exist "part00.mp4" set "rc=1"
popd
if not "%rc%"=="0" goto failed
echo [OK] "%out%"
set /a good+=1 >nul
goto advance

:failed
echo [ERROR] "%~f1" - Check the messages above. Output may be incomplete.
set /a bad+=1 >nul
:advance
shift /1
goto next

:done
echo.
echo Completed: %good%   Failed: %bad%
pause
if not "%bad%"=="0" exit /b 1
exit /b 0

:usage
echo Drag and drop one or more video files onto this BAT file.
pause
exit /b 1

:missing
echo FFmpeg not found. Place ffmpeg.exe beside this BAT file or add it to PATH.
pause
exit /b 1
