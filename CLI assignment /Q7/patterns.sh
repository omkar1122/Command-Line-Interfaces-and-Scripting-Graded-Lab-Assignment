#!/bin/bash

# This command checks whether exactly one input file is provided.
# It ensures the script knows which file to process.
if [ $# -ne 1 ]; then
    echo "Error: Please provide exactly one input file."
    exit 1
fi

# This command checks whether the input file exists and is readable.
# It prevents processing invalid or inaccessible files.
if [ ! -r "$1" ]; then
    echo "Error: Input file does not exist or is not readable."
    exit 1
fi

# This command clears previous output files to avoid mixing old data.
# It ensures the results contain only current execution output.
> vowels.txt
> consonants.txt
> mixed.txt

# This command converts all text to lowercase and splits it into words.
# Non-alphabetic characters are treated as word separators.
tr 'A-Z' 'a-z' < "$1" | tr -cs 'a-z' '\n' | while read word
do
    # This condition checks whether the word contains only vowels.
    # Matching words are written to vowels.txt.
    if [[ "$word" =~ ^[aeiou]+$ ]]; then
        echo "$word" >> vowels.txt

    # This condition checks whether the word contains only consonants.
    # Matching words are written to consonants.txt.
    elif [[ "$word" =~ ^[bcdfghjklmnpqrstvwxyz]+$ ]]; then
        echo "$word" >> consonants.txt

    # This condition checks whether the word starts with a consonant and contains vowels.
    # Such words are written to mixed.txt.
    elif [[ "$word" =~ ^[bcdfghjklmnpqrstvwxyz] ]] && [[ "$word" =~ [aeiou] ]]; then
        echo "$word" >> mixed.txt
    fi
done
