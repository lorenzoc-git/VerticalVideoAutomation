@echo off
setlocal enabledelayedexpansion

:: Forces the script to run from the folder it is saved in
cd /d "%~dp0"

:: --- CONFIGURATION ---
set "MODEL_PATH=ggml-base.en.bin"
set "INPUT_VIDEO=%~1"

:: Check if a file was dropped or passed
if "%INPUT_VIDEO%"=="" (
    echo Usage: Drag and drop a video onto this file, or run:
    echo vertical_captioner.bat "C:\path\to\video.mp4"
    pause
    exit /b
)

:: Check if the whisper model actually exists in this folder
if not exist "%MODEL_PATH%" (
    echo ERROR: Could not find '%MODEL_PATH%' in this folder.
    pause
    exit /b
)

:: Extract filename without the path and without the extension
set "SAFE_TITLE=%~n1"

:: Escape characters that trip up FFmpeg's filter engine
set "SAFE_TITLE=%SAFE_TITLE::=\:%"
set "SAFE_TITLE=%SAFE_TITLE:'=\'%"

set "TEMP_SRT=temp_subs.srt"
set "OUTPUT_VIDEO=%~n1_vertical.mp4"

:: Hardcoded path to standard Windows Arial font, properly escaped for FFmpeg filters (C\:/Windows/Fonts/arial.ttf)
set "FONT_PATH=C\:/Windows/Fonts/arial.ttf"

echo Step 1: Generating AI Auto-Captions with Whisper...
ffmpeg -y -i "%INPUT_VIDEO%" -vn -af "whisper=model='%MODEL_PATH%':language=en:format=srt:destination=%TEMP_SRT%" -f null -

if not exist "%TEMP_SRT%" (
    echo ERROR: Whisper failed to generate the subtitle file.
    pause
    exit /b
)

echo.
echo Step 2: Processing video layout and burning elements...
:: We now feed fontfile directly to drawtext and force_style to subtitles to ignore Fontconfig completely
ffmpeg -y -i "%INPUT_VIDEO%" -vf "scale=1080:-2,pad=1080:1920:(ow-iw)/2:(oh-ih)/2:black,drawtext=fontfile='%FONT_PATH%':text='%SAFE_TITLE%':fontcolor=white:fontsize=48:x=(w-text_w)/2:y=300,subtitles=%TEMP_SRT%:force_style='Fontname=Arial,Alignment=2,MarginV=250,Fontsize=18,PrimaryColour=&H00FFFF,Outline=1,Shadow=0'" -c:a copy "%OUTPUT_VIDEO%"

:: Clean up the temporary subtitle file
if exist "%TEMP_SRT%" del "%TEMP_SRT%"

echo.
echo Done! Output saved as: %OUTPUT_VIDEO%
pause