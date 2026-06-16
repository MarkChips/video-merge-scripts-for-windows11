# Combine MP4 Videos with FFmpeg

This script is designed for combining MP4 videos located within a Windows 11 folder. Follow the instructions below to set up and use the script effectively.

## Installation

1. **Install the script** in `C:\Scripts\`.
2. **Install FFmpeg** using Chocolatey by running the following command in an elevated PowerShell:
   ```powershell
   choco install ffmpeg
   ```

## Registry Setup

To add the script to the context menu for folders:

1. Press `Win + R`, type `regedit`, and press `Enter`.
2. Navigate to `HKEY_CLASSES_ROOT\Directory\shell`.
3. Right-click on `shell`, select `New > Key`, and name it `CombineWithFFmpeg`.
4. Double-click the `(default)` value and set it to `Combine with ffmpeg`.
5. Right-click on `CombineWithFFmpeg`, select `New > Key`, and name it `command`.
6. Double-click the `(default)` value in the `command` key and set it to:
   ```plaintext
   "C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "Set-Location '%V'; & 'C:\Scripts\concat.ps1'"
   ```

## Usage

1. Create a folder containing only the MP4 videos you wish to combine.
2. Right-click the folder, select `Show more options`, and then click on your script `Combine with ffmpeg`.
3. A PowerShell window will briefly appear as the script runs.
4. Upon completion, you will find a new MP4 file named after the modified date of the original first file, which combines all other video files in the folder.

## Notes

- Ensure that all video files are in MP4 format for the script to work correctly.
- The resulting video file will be created in the same directory as the original videos.

## License

MIT License

## Credits

Scripts and README by Mark Chipperfield.
