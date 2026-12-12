#!/bin/bash
# Student Grade Average Calculator - Bash version
# Bash is a shell scripting language. It is INTERPRETED: bash reads
# and runs this script file line by line. There is no compile step
# and no executable binary is built (the chmod +x below only makes
# the script file itself directly runnable).
#
# Run it with:
#     bash script.sh                  (uses the sample marks below)
#     bash script.sh 80 90 70         (uses the marks you pass in)
#     ./script.sh 80 90 70            (same, after chmod +x script.sh)

# Greeting, plus who is logged in and the current date/time.
# whoami prints the username; date prints the current date.
echo "Student Grade Average Calculator"
echo "Hello, $(whoami)!"
echo "Today is: $(date)"
echo "Name: Ahmed"

# The marks to average come from the command-line arguments.
# "$@" means "all the arguments that were passed in".
# If no arguments were passed, use Ahmed's sample marks as defaults.
if [ $# -eq 0 ]; then
    set -- 85 70 60 90 75
fi

# Add up all the marks using a loop over the arguments.
total=0
count=0
for mark in "$@"; do
    total=$((total + mark))
    count=$((count + 1))
done

# Work out the average (whole-number division in bash: 380 / 5 = 76).
average=$((total / count))

# Print the marks, the average, and pass/fail.
echo "Marks: $@"
echo "Average: $average"

# A student passes if the average is 50 or more.
if [ "$average" -ge 50 ]; then
    echo "Result: Pass"
else
    echo "Result: Fail"
fi
