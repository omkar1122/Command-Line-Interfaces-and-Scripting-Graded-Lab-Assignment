#!/bin/bash

# This command checks whether input.txt exists and is readable.
# It prevents the script from failing if the file is missing or inaccessible.
if [ ! -r "input.txt" ]; then
    echo "Error: input.txt does not exist or is not readable."
    exit 1
fi

# This command converts all text to lowercase and splits it into words.
# Non-alphabetic characters are treated as word separators.
words=$(tr 'A-Z' 'a-z' < input.txt | tr -cs 'a-z' '\n')

# This command finds the shortest word in the file.
# Words are prefixed with their length and sorted numerically.
shortest=$(echo "$words" | awk '{ print length, $0 }' | sort -n | head -n 1)

# This command finds the longest word in the file.
# Sorting in reverse numerical order ensures the longest word appears first.
longest=$(echo "$words" | awk '{ print length, $0 }' | sort -nr | head -n 1)

# This command calculates the average word length.
# The total length of all words is divided by the number of words.
average=$(echo "$words" | awk '{ total += length; count++ } END { if (count>0) print total/count; else print 0 }')

# This command counts the total number of unique words.
# Sorting and uniq remove duplicates before counting.
unique_count=$(echo "$words" | sort | uniq | wc -l)

# This command displays the shortest word result.
# It shows the length followed by the actual word.
echo "Shortest word (length word): $shortest"

# This command displays the longest word result.
# It shows the length followed by the actual word.
echo "Longest word (length word): $longest"

# This command displays the average word length.
# The value represents the mean length of all words in the file.
echo "Average word length: $average"

# This command displays the total number of unique words.
# It reflects how many distinct words appear in the text.
echo "Total number of unique words: $unique_count"
