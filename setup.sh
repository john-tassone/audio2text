#!/bin/bash

# Setup script for audio2text project
# This script installs necessary dependencies for Whisper audio transcription

set -e  # Exit on any error

echo "Updating package list..."
sudo apt update

echo "Installing FFmpeg..."
sudo apt install -y ffmpeg

echo "Checking FFmpeg installation..."
if command -v ffmpeg &> /dev/null; then
    echo "FFmpeg installed successfully: $(ffmpeg -version | head -1)"
else
    echo "Error: FFmpeg installation failed"
    exit 1
fi

echo "Checking Python3 installation..."
if ! command -v python3 &> /dev/null; then
    echo "Installing Python3..."
    sudo apt install -y python3 python3-venv
else
    echo "Python3 is already installed"
fi

echo "Installing python3-venv if not present..."
sudo apt install -y python3-venv

echo "Creating virtual environment '.venv'..."
python3 -m venv .venv

echo "Activating virtual environment..."
source .venv/bin/activate

echo "Installing Python requirements..."
if [ -f requirements.txt ]; then
    pip install --upgrade pip
    pip install -r requirements.txt
    echo "Requirements installed successfully"
else
    echo "Warning: requirements.txt not found. Please ensure it exists."
fi

echo "Setup complete! Activate the environment with 'source .venv/bin/activate' before running scripts."