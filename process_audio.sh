#!/bin/bash

# Activate virtual environment
source .venv/bin/activate

# Create directories if they don't exist
mkdir -p output
mkdir -p processed

# Check if input directory exists
if [ ! -d input ]; then
    echo "Input folder does not exist. Please create an 'input' folder and place your .m4a files there."
    exit 1
fi

# Process each .m4a file in the input directory
for file in input/*.m4a; do
    # Skip if no .m4a files found
    if [ ! -f "$file" ]; then
        echo "No .m4a files found in input folder."
        exit 0
    fi
    
    echo "Processing: $file"
    
    # Run whisper command
    whisper "$file" --model turbo --output_format txt --language en --output_dir output/ --threads 12
    
    # Check if whisper was successful before moving
    if [ $? -eq 0 ]; then
        echo "Moving $file to processed folder..."
        mv "$file" processed/
    else
        echo "Error processing $file. Skipping move."
    fi
done

echo "All files processed!"
