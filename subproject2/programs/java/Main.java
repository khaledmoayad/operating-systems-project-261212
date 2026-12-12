// Student Grade Average Calculator - Java version
// Java is COMPILED, but not straight to machine code.
// The Java compiler (javac) translates this source file into
// bytecode stored in a .class file. Then the Java Virtual Machine
// (JVM, started with the "java" command) runs that bytecode.
// So there are two steps: compile to bytecode, then run on the JVM.
//
// The class name "Main" must match the file name "Main.java".
//
// Compile and run with:
//     javac Main.java
//     java Main

public class Main {
    public static void main(String[] args) {

        // The sample student and his sample marks.
        String name = "Ahmed";
        int[] marks = {85, 70, 60, 90, 75};

        // Add up all the marks using a loop.
        int total = 0;
        for (int i = 0; i < marks.length; i++) {
            total = total + marks[i];
        }

        // Work out the average. Cast to double so we get a decimal
        // answer (76.00) instead of whole-number division.
        double average = (double) total / marks.length;

        // Print the name, each mark, the average, and pass/fail.
        System.out.println("Student Grade Average Calculator");
        System.out.println("Name: " + name);
        System.out.print("Marks:");
        for (int i = 0; i < marks.length; i++) {
            System.out.print(" " + marks[i]);
        }
        System.out.println();
        System.out.printf("Average: %.2f%n", average);

        // A student passes if the average is 50 or more.
        if (average >= 50) {
            System.out.println("Result: Pass");
        } else {
            System.out.println("Result: Fail");
        }
    }
}
