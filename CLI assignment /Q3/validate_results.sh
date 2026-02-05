#!/bin/bash

# Initialize counter for students who passed all subjects.
# This variable will track the total number of fully passed students.
pass_all=0

# Initialize counter for students who failed in exactly one subject.
# This variable will track students who failed only one subject.
fail_one=0

# Read the marks.txt file line by line using a while loop.
# IFS is set to comma to correctly separate roll number, name, and marks.
while IFS=',' read -r roll name m1 m2 m3
do
    # Initialize failure count for the current student.
    # This variable counts how many subjects the student failed.
    fail_count=0

    # Check if Marks1 is less than the passing mark.
    # If true, the student is considered failed in this subject.
    if [ "$m1" -lt 33 ]; then
        fail_count=$((fail_count + 1))
    fi

    # Check if Marks2 is less than the passing mark.
    # This condition evaluates failure in the second subject.
    if [ "$m2" -lt 33 ]; then
        fail_count=$((fail_count + 1))
    fi

    # Check if Marks3 is less than the passing mark.
    # This condition evaluates failure in the third subject.
    if [ "$m3" -lt 33 ]; then
        fail_count=$((fail_count + 1))
    fi

    # Check if the student has passed all subjects.
    # If no subject is failed, the student is printed as passed.
    if [ "$fail_count" -eq 0 ]; then
        echo "$name passed all subjects"
        pass_all=$((pass_all + 1))

    # Check if the student failed in exactly one subject.
    # If true, the student name is printed and counted.
    elif [ "$fail_count" -eq 1 ]; then
        echo "$name failed in exactly one subject"
        fail_one=$((fail_one + 1))
    fi

# marks.txt is used as input for the while loop.
# The loop processes each student record one by one.
done < marks.txt

# Display the total number of students who passed all subjects.
# This provides a summary count for fully successful students.
echo "Total students passed all subjects: $pass_all"

# Display the total number of students who failed in exactly one subject.
# This provides a summary count for partial failures.
echo "Total students failed in exactly one subject: $fail_one"
