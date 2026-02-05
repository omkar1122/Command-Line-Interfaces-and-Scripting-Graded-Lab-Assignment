#!/bin/bash

# This command checks whether the input file emails.txt exists and is readable.
# It prevents the script from failing if the file is missing or inaccessible.
if [ ! -r "emails.txt" ]; then
    echo "Error: emails.txt does not exist or is not readable."
    exit 1
fi

# This command extracts all valid email addresses using a regular expression.
# The output is redirected to valid.txt to store only correctly formatted emails.
grep -E '^[a-zA-Z0-9]+@[a-zA-Z]+\.com$' emails.txt > valid.txt

# This command extracts all invalid email addresses by inverting the match.
# The output is redirected to invalid.txt to store incorrectly formatted emails.
grep -Ev '^[a-zA-Z0-9]+@[a-zA-Z]+\.com$' emails.txt > invalid.txt

# This command sorts the valid email list to prepare for duplicate removal.
# Sorting is required so that identical emails appear consecutively.
sort valid.txt > temp.txt

# This command removes duplicate email entries from the sorted list.
# uniq keeps only unique valid email addresses.
uniq temp.txt > valid.txt

# This command removes the temporary file used during processing.
# It cleans up unnecessary intermediate files.
rm temp.txt
