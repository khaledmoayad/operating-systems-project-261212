/* Student Grade Average Calculator - C version
   C is a COMPILED language: a compiler (gcc) translates this source
   file into a machine-code executable program called "main".
   You do not run the .c file directly.

   Compile and run with:
       gcc main.c -o main
       ./main
*/

#include <stdio.h>

int main(void) {
    /* The sample student and his sample marks. */
    char *name = "Ahmed";
    int marks[] = {85, 70, 60, 90, 75};

    /* How many marks? The compiler works this out from the array:
       divide the total size by the size of one int. */
    int count = sizeof(marks) / sizeof(marks[0]);

    /* Add up all the marks using a loop. */
    int total = 0;
    for (int i = 0; i < count; i++) {
        total = total + marks[i];
    }

    /* Work out the average. Cast to double so we get a decimal
       answer (76.00) instead of whole-number division. */
    double average = (double)total / count;

    /* Print the name, each mark, the average, and pass/fail. */
    printf("Student Grade Average Calculator\n");
    printf("Name: %s\n", name);
    printf("Marks:");
    for (int i = 0; i < count; i++) {
        printf(" %d", marks[i]);
    }
    printf("\n");
    printf("Average: %.2f\n", average);

    /* A student passes if the average is 50 or more. */
    if (average >= 50) {
        printf("Result: Pass\n");
    } else {
        printf("Result: Fail\n");
    }

    return 0;
}
