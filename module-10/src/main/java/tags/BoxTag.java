/*
  Name: Fernando Contreras
  Date: December 15, 2026
  Assignment: CSD 430 Module 10 - Creating Custom Tags
  Purpose: Custom tag that wraps its body in a titled box, showing how a tag can hold content.
*/
package tags;

import jakarta.servlet.jsp.JspException;
import jakarta.servlet.jsp.JspWriter;
import jakarta.servlet.jsp.tagext.SimpleTagSupport;
import java.io.IOException;

// A custom tag with an attribute and a body, used like this:
//     <fc:box title="Interstellar"> ...anything... </fc:box>
public class BoxTag extends SimpleTagSupport {

    private String title;

    public void setTitle(String title) {
        this.title = title;
    }

    @Override
    public void doTag() throws JspException, IOException {
        JspWriter out = getJspContext().getOut();

        out.println("<div class=\"box\">");
        out.println("  <h3>" + escapeHtml(title) + "</h3>");

        // Run the content that was written between <fc:box> and </fc:box>
        // and send its output to the page (null means "write to the page's own output")
        getJspBody().invoke(null);

        out.println("</div>");
    }

    // Replaces the characters that have a special meaning in HTML, so the title is always shown as text
    private String escapeHtml(String text) {
        if (text == null) {
            return "";
        }
        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;")
                   .replace("'", "&#39;");
    }
}
