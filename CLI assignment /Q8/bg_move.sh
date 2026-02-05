#!/bin/bash

# This command checks whether exactly one directory path is provided.
# It ensures the script knows which directory to process.
if [ $# -ne 1 ]; then
    echo "Error: Please provide exactly one directory path."
    exit 1
fi

# This command checks whether the given path exists and is a directory.
# It prevents errors caused by invalid or missing directories.
if [ ! -d "$1" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

# This command creates a backup directory inside the given directory if it does not exist.
# It ensures there is a destination folder for moving files.
mkdir -p "$1/backup"

# This command displays the PID of the current script.
# $$ represents the process ID of the running shell script.
echo "Script PID: $$"

# This loop iterates over each file in the given directory.
# It processes one file at a time for background movement.
for file in "$1"/*
do
    # This condition checks whether the item is a regular file.
    # It avoids moving directories or special files.
    if [ -f "$file" ]; then
        mv "$file" "$1/backup/" &
        # The mv command runs in the background using &.

        echo "Moved $(basename "$file") with background PID $!"
        # $! displays the PID of the most recent background process.
    fi
done

# This command waits for all background processes to complete.
# It ensures all file move operations finish before the script exits.
wait

# This message confirms that all background jobs have finished execution.
# It indicates successful completion of the script.
echo "All background file move operations completed."
