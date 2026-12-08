<<<<<<< HEAD
# VerticalVideoAutomation
Simple automation workflow that optimizes long-form videos into vertical content, with subtitles in Python
=======
# Vertical Captioner

Windows drag-and-drop tool that turns a landscape video into a vertical (9:16) clip with AI-generated captions burned in.

## What it does

1. Transcribes the audio with FFmpeg’s Whisper filter (`ggml-base.en.bin`)
2. Scales and letterboxes the video to **1080×1920**
3. Draws the source filename as a centered title
4. Burns yellow subtitles near the bottom
5. Writes `<name>_vertical.mp4` next to the input

## Requirements

- **Windows**
- **FFmpeg** built with Whisper support, available on your `PATH`
- **Whisper model** `ggml-base.en.bin` in this folder
- **Arial** at `C:\Windows\Fonts\arial.ttf` (used for title and captions)

### Get the Whisper model

Download `ggml-base.en.bin` from the [ggerganov/whisper.cpp](https://github.com/ggerganov/whisper.cpp) model releases (or any compatible ggml English base model) and place it in this directory.

## Usage

**Drag and drop** a video onto `automation.bat`, or run:

```bat
automation.bat "C:\path\to\video.mp4"
```

Output example: `video.mp4` → `video_vertical.mp4`

## Notes

- English only (`language=en`)
- Temporary `temp_subs.srt` is created during processing and deleted afterward
- Audio is copied without re-encoding (`-c:a copy`)
>>>>>>> b09e56b (migrated project to github)
