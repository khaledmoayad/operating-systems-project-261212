# Student Grade Average Calculator - Python version
# Python is an INTERPRETED language: the python3 program reads and
# runs this source file directly. There is no separate compile step
# and no executable file is created.
#
# Run it with:  python3 main.py

# The sample student and his sample marks (built in, so the demo
# runs the same every time without typing anything in).
name = "Ahmed"
marks = [85, 70, 60, 90, 75]

# Add up all the marks using a loop.
total = 0
for mark in marks:
    total = total + mark

# Work out the average: total divided by how many marks there are.
average = total / len(marks)

# Print the results.
print("Student Grade Average Calculator")
print("Name:", name)
print("Marks:", marks)
print("Average:", f"{average:.2f}")

# A student passes if the average is 50 or more.
if average >= 50:
    print("Result: Pass")
else:
    print("Result: Fail")
