@echo off
setlocal
set "PROJECT_DIR=%~dp0alborz"
set "GODOT_EXE=%GODOT_PATH%"
if not defined GODOT_EXE if exist "%USERPROFILE%\Downloads\Godot_v4.8-stable_win64.exe\Godot_v4.8-stable_win64.exe" set "GODOT_EXE=%USERPROFILE%\Downloads\Godot_v4.8-stable_win64.exe\Godot_v4.8-stable_win64.exe"

if not defined GODOT_EXE if exist "%~dp0..\Godot_v4.8-stable_win64.exe\Godot_v4.8-stable_win64.exe" set "GODOT_EXE=%~dp0..\Godot_v4.8-stable_win64.exe\Godot_v4.8-stable_win64.exe"
if not defined GODOT_EXE (
    where godot.exe >nul 2>nul
    if not errorlevel 1 set "GODOT_EXE=godot.exe"
)

if not defined GODOT_EXE (
    echo Install Godot 4.8, then open alborz\project.godot in Godot's Project Manager.
    echo Or set GODOT_PATH to the full path of the Godot executable and try again.
    pause
    exit /b 1
)

if not exist "%PROJECT_DIR%\project.godot" (
    echo Could not find the Godot project at "%PROJECT_DIR%\project.godot".
    pause
    exit /b 1
)

if /i "%~1"=="forest" (
    start "" "%GODOT_EXE%" --path "%PROJECT_DIR%" -- --forest-test
) else if /i "%~1"=="nest" (
    start "" "%GODOT_EXE%" --path "%PROJECT_DIR%" -- --nest-test
) else if /i "%~1"=="ridge" (
    start "" "%GODOT_EXE%" --path "%PROJECT_DIR%" -- --ridge-test
) else (
    start "" "%GODOT_EXE%" --path "%PROJECT_DIR%"
)
