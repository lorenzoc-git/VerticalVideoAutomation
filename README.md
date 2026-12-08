# Auto Short-Form Workflow

One-drop automation that turns a landscape video into a ready-to-post vertical short — framed for TikTok, Reels, and Shorts, with AI captions burned in.

## Workflow

Drop a landscape clip onto `automation.bat`. The script:

1. **Transcribes** the audio with Whisper (`ggml-base.en.bin`)
2. **Reframes** to portrait **1080×1920** (scaled + letterboxed)
3. **Titles** the video with the source filename
4. **Burns in** yellow captions near the bottom
5. **Exports** `<name>_vertical.mp4` next to the input

Landscape in → short-form out. No manual editing.

## Requirements

- **Windows**
- **FFmpeg** with Whisper support on your `PATH`
- **Whisper model** `ggml-base.en.bin` in this folder
- **Arial** at `C:\Windows\Fonts\arial.ttf`

### Get the Whisper model

Download `ggml-base.en.bin` from the [ggerganov/whisper.cpp](https://github.com/ggerganov/whisper.cpp) model releases and place it here.

## Usage

Drag and drop a video onto `automation.bat`, or run:

```bat
automation.bat "C:\path\to\video.mp4"
```

Example: `interview.mp4` → `interview_vertical.mp4`

## Notes

- English captions (`language=en`)
- Temporary `temp_subs.srt` is cleaned up after export
- Audio is copied as-is (`-c:a copy`)
