#!/bin/bash

# This command checks whether exactly one command-line argument is provided.
# If the condition fails, the script stops because correct input is required.
if [ $# -ne 1 ]; then
    echo "Error: Please provide exactly one argument."
    exit 1
fi

# This command checks whether the provided path exists in the system.
# If the path does not exist, further file or directory operations are avoided.
if [ ! -e "$1" ]; then
    echo "Error: Path does not exist."
    exit 1
fi

# This condition checks whether the given argument is a regular file.
# If true, the script proceeds to analyze the file contents.
if [ -f "$1" ]; then
    wc "$1"
    # The wc command displays the number of lines, words, and characters in the file.

# This condition checks whether the given argument is a directory.
# If true, the script performs file counting operations inside the directory.
elif [ -d "$1" ]; then
    find "$1" -type f | wc -l
    # This command finds all files in the directory and counts the total number of files.

    find "$1" -type f -name "*.txt" | wc -l
    # This command filters only .txt files and counts how many are present.

# This condition handles cases where the argument is neither a file nor a directory.
# It ensures unsupported file types are reported properly.
else
    echo "Error: Unsupported file type."
fi
