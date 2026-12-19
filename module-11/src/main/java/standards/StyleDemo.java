/*
  Name: Fernando Contreras
  Date: December 16, 2026
  Assignment: CSD 430 Module 11 - Coding Standards (Assignment 11.2)
  Purpose: Runs the "before" and "after" versions side by side to show they give the same output.
*/
package standards;

public class StyleDemo {

    public static void main(String[] args) {
        int[] runtimes = {169, 105, 45, 0};

        for (int minutes : runtimes) {
            String before = bad_runtime_formatter.f(minutes);
            String after = RuntimeFormatter.format(minutes);
            System.out.println(minutes + " -> before: " + before
                    + " | after: " + after
                    + " | same: " + before.equals(after));
        }
    }
}
