# Audio2Text

A simple bash script project for transcribing audio files to text using OpenAI's Whisper model.

## What is this project?

This project provides automated audio transcription using the Whisper AI model. It processes `.m4a` audio files, converts them to text using the turbo model with English language detection, and organizes the workflow with input/output folders.

## Features

- Batch processing of `.m4a` files
- Uses Whisper turbo model for fast transcription
- English language detection
- Multi-threaded processing (12 threads)
- Automatic file organization (input → processing → processed)
- Error handling and logging

## Prerequisites

- Linux system with apt package manager
- Internet connection for downloading dependencies
- Audio files in `.m4a` format

## Setup

1. Clone or download this project to your local machine.

2. Run the setup script to install all dependencies:
   ```bash
   ./setup.sh
   ```

   This script will:
   - Update your package list
   - Install FFmpeg (required for audio processing)
   - Install Python3 and virtual environment tools
   - Create a Python virtual environment (`.venv`)
   - Install required Python packages from `requirements.txt`

3. The setup script requires sudo access for installing system packages.

## Usage

1. Create an `input` folder in the project directory:
   ```bash
   mkdir input
   ```

2. Place your `.m4a` audio files in the `input` folder.

3. Run the processing script:
   ```bash
   ./process_audio.sh
   ```

   The script will:
   - Activate the virtual environment
   - Process each `.m4a` file in the `input` folder
   - Generate `.txt` transcription files in the `output` folder
   - Move processed audio files to the `processed` folder

4. Check the `output` folder for your transcription files.

## File Structure

```
audio2text/
├── setup.sh           # Setup script for dependencies
├── process_audio.sh   # Main processing script
├── requirements.txt   # Python dependencies
├── input/             # Place your .m4a files here
├── output/            # Generated .txt files appear here
├── processed/         # Processed .m4a files are moved here
└── README.md          # This file
```

## Requirements

FFmpeg
Python3
Python requirements as per `requirements.txt` file


## Troubleshooting

- If you get permission errors, make sure the scripts are executable: `chmod +x setup.sh process_audio.sh`
- Ensure FFmpeg is properly installed by running `ffmpeg -version`
- If Whisper fails, check that the virtual environment is activated and requirements are installed
- For large files, processing may take time depending on your hardware

## License

This project is for educational and personal use.