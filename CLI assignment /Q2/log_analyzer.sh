#!/bin/bash

# This command checks whether exactly one command-line argument is provided.
# If not, the script exits because a log file name is required.
if [ $# -ne 1 ]; then
    echo "Error: Please provide exactly one log file as an argument."
    exit 1
fi

# This command checks whether the file exists and is readable.
# It prevents the script from failing due to missing files or permission issues.
if [ ! -r "$1" ]; then
    echo "Error: Log file does not exist or is not readable."
    exit 1
fi

# This command counts the total number of log entries by counting lines.
# Each line represents one log entry in the file.
total_entries=$(wc -l < "$1")

# This command counts how many log entries contain the INFO level.
# grep -c searches for matching lines and returns their count.
info_count=$(grep -c " INFO " "$1")

# This command counts how many log entries contain the WARNING level.
# The output represents total WARNING messages in the log.
warning_count=$(grep -c " WARNING " "$1")

# This command counts how many log entries contain the ERROR level.
# It helps identify critical issues in the system.
error_count=$(grep -c " ERROR " "$1")

# This command extracts the most recent ERROR message from the log file.
# tail -n 1 ensures only the latest ERROR entry is selected.
recent_error=$(grep " ERROR " "$1" | tail -n 1)

# This command stores the current date in YYYY-MM-DD format.
# The date is used to generate a uniquely named report file.
current_date=$(date +%F)

# This command creates the report file name using the current date.
# It ensures reports are organized by date.
report_file="logsummary_${current_date}.txt"
y
# This block writes all computed results into the report file.
# Output redirection ensures the summary is saved for later review.
{
    echo "Log Summary Report"
    echo "------------------"
    echo "Total Entries: $total_entries"
    echo "INFO Messages: $info_count"
    echo "WARNING Messages: $warning_count"
    echo "ERROR Messages: $error_count"
    echo ""
    echo "Most Recent ERROR Message:"
    echo "$recent_error"
} > "$report_file"

# This command displays the summary results on the terminal.
# It allows the user to view the analysis immediately.
echo "Total Entries: $total_entries"
echo "INFO Messages: $info_count"
echo "WARNING Messages: $warning_count"
echo "ERROR Messages: $error_count"
echo "Most Recent ERROR Message:"
echo "$recent_error"

# This command confirms successful creation of the report file.
# It informs the user where the summary has been saved.
echo "Report generated: $report_file"
