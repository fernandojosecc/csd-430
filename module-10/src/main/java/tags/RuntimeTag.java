/*
  Name: Fernando Contreras
  Date: December 15, 2026
  Assignment: CSD 430 Module 10 - Creating Custom Tags
  Purpose: Custom tag that turns a number of minutes into a readable runtime such as "2 h 49 min".
*/
package tags;

import jakarta.servlet.jsp.JspException;
import jakarta.servlet.jsp.JspWriter;
import jakarta.servlet.jsp.tagext.SimpleTagSupport;
import java.io.IOException;

// A simple custom tag with one attribute and no body, used like this:
//     <fc:runtime minutes="169"/>
// A tag handler is a Java class that extends SimpleTagSupport. The JSP container calls
// setMinutes() for each attribute in the tag, then calls doTag() to produce the output.
public class RuntimeTag extends SimpleTagSupport {

    // The tag's attribute. The container fills it in by calling the setter below.
    private int minutes;

    public void setMinutes(int minutes) {
        this.minutes = minutes;
    }

    @Override
    public void doTag() throws JspException, IOException {
        JspWriter out = getJspContext().getOut();

        if (minutes <= 0) {
            out.print("Unknown");
            return;
        }

        int hours = minutes / 60;
        int remainingMinutes = minutes % 60;

        if (hours > 0) {
            out.print(hours + " h ");
        }
        out.print(remainingMinutes + " min");
    }
}
