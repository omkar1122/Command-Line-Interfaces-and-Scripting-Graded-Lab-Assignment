#!/bin/bash

# This command checks whether both directories dirA and dirB exist.
# It prevents comparison errors if either directory is missing.
if [ ! -d "dirA" ] || [ ! -d "dirB" ]; then
    echo "Error: dirA or dirB does not exist."
    exit 1
fi

# This command lists files that exist only in dirA.
# comm compares sorted file lists and -23 suppresses common and dirB-only files.
echo "Files only in dirA:"
comm -23 <(ls dirA | sort) <(ls dirB | sort)

# This command lists files that exist only in dirB.
# comm -13 suppresses common and dirA-only files.
echo "Files only in dirB:"
comm -13 <(ls dirA | sort) <(ls dirB | sort)

# This loop iterates over files that are common in both directories.
# It allows content comparison for files with the same name.
echo "Comparing common files:"
for file in $(comm -12 <(ls dirA | sort) <(ls dirB | sort))
do
    # This command compares the contents of two files byte by byte.
    # cmp exits with status 0 if files are identical.
    cmp "dirA/$file" "dirB/$file" > /dev/null

    if [ $? -eq 0 ]; then
        echo "$file : Files are identical"
        # This output confirms that both files have the same content.
    else
        echo "$file : Files are different"
        # This output confirms that file contents do not match.
    fi
done
