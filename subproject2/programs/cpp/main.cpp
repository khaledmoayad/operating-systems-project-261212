// Student Grade Average Calculator - C++ version
// C++ is a COMPILED language: a compiler (g++) translates this source
// file into a machine-code executable program called "main".
// You do not run the .cpp file directly.
//
// Compile and run with:
//     g++ main.cpp -o main
//     ./main

#include <iostream>
#include <string>
using namespace std;

int main() {
    // The sample student and his sample marks.
    string name = "Ahmed";
    int marks[] = {85, 70, 60, 90, 75};

    // How many marks? sizeof gives the total bytes; dividing by the
    // size of one int gives the number of marks.
    int count = sizeof(marks) / sizeof(marks[0]);

    // Add up all the marks using a loop.
    int total = 0;
    for (int i = 0; i < count; i++) {
        total = total + marks[i];
    }

    // Work out the average. Cast to double so we get a decimal
    // answer (76.00) instead of whole-number division.
    double average = (double)total / count;

    // Print the name, each mark, the average, and pass/fail.
    cout << "Student Grade Average Calculator" << endl;
    cout << "Name: " << name << endl;
    cout << "Marks:";
    for (int i = 0; i < count; i++) {
        cout << " " << marks[i];
    }
    cout << endl;

    // Set the output to always show 2 decimal places, e.g. 76.00.
    cout.setf(ios::fixed);
    cout.precision(2);
    cout << "Average: " << average << endl;

    // A student passes if the average is 50 or more.
    if (average >= 50) {
        cout << "Result: Pass" << endl;
    } else {
        cout << "Result: Fail" << endl;
    }

    return 0;
}
