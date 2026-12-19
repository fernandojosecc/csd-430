/*
  Name: Fernando Contreras
  Date: December 16, 2026
  Assignment: CSD 430 Module 11 - Coding Standards (Assignment 11.2)
  Purpose: The "after" example: the same logic, written to follow the Oracle and Google Java style rules.
*/
package standards;

/**
 * Turns a movie runtime in minutes into short text such as "2 h 49 min".
 */
public final class RuntimeFormatter {

    private static final int MINUTES_PER_HOUR = 60;
    private static final String UNKNOWN_TEXT = "Unknown";

    // Utility class: nobody should create an object of it.
    private RuntimeFormatter() {
    }

    /**
     * Formats a runtime for display.
     *
     * @param totalMinutes the runtime in minutes
     * @return text like "2 h 49 min", or "Unknown" if the runtime is not positive
     */
    public static String format(int totalMinutes) {
        if (totalMinutes <= 0) {
            return UNKNOWN_TEXT;
        }

        int hours = totalMinutes / MINUTES_PER_HOUR;
        int remainingMinutes = totalMinutes % MINUTES_PER_HOUR;

        if (hours > 0) {
            return hours + " h " + remainingMinutes + " min";
        }
        return remainingMinutes + " min";
    }
}
