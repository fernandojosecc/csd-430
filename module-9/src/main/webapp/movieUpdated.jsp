<%--
  Name: Fernando Contreras
  Date: December 3, 2026
  Assignment: CSD 430 Module 8 - CRUD-UPDATE and JavaBeans (Project Part 3)
  Purpose: Display the updated movie record in a table with the field titles and field types in the header.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException, beans.MovieBean" %>
<%
    // Read the record that was just updated, using the key sent by updateMovie.jsp
    MovieBean movieBean = new MovieBean();
    boolean found = false;
    String errorMessage = "";

    try {
        found = movieBean.loadMovie(Integer.parseInt(request.getParameter("id").trim()));
        if (!found) {
            errorMessage = "There is no movie with that ID in the database.";
        }
    } catch (NumberFormatException | NullPointerException e) {
        errorMessage = "No movie was selected. Please choose a movie to update first.";
    } catch (SQLException e) {
        application.log("Could not read the updated movie from the database", e);
        errorMessage = "The movie could not be loaded. Make sure MySQL is running and that "
                     + "the CSD430 database and its table exist.";
    }

    // Field titles, types, and descriptions come from the bean so every page uses the same wording
    String[] fieldTitles = movieBean.getFieldTitles();
    String[] fieldTypes = movieBean.getFieldTypes();
    String[] fieldDescriptions = movieBean.getFieldDescriptions();

    // The values for the table row, in the same order as the field titles (already escaped for HTML)
    String[] values = movieBean.getDisplayValues();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Movie Updated</title>
    <%-- Fallback styles: keep the page readable if style.css cannot be found. The external sheet below adds the full design. --%>
    <style>
        body { font-family: Arial, sans-serif; background-color: #eef3f9; margin: 0; padding: 24px; }
        .page { max-width: 960px; margin: 0 auto; background-color: #ffffff; padding: 24px 32px; }
        h1, h2 { color: #1f4e79; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #c9d6e6; padding: 8px 12px; text-align: left; }
        th { background-color: #1f4e79; color: #ffffff; }
    </style>
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <div class="page">
        <h1>Movie Updated</h1>

        <% if (!found) { %>
            <p class="error"><%= errorMessage %></p>
        <% } else { %>
            <p class="success">The record for Movie ID <strong><%= values[0] %></strong> was updated. This is what is saved in the database now.</p>

            <p class="description">
                The table below shows the updated record from the <strong>fernando_movies_data</strong>
                table in the CSD430 database, read through a JavaBean.
            </p>

            <h2>Record Description</h2>
            <p>
                The table shows one record. Each column is one field. The column headings show each
                field's title and the type of data it holds.
            </p>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <% for (int h = 0; h < fieldTitles.length; h++) { %>
                                <th><%= fieldTitles[h] %><br><small><%= fieldTypes[h] %></small></th>
                            <% } %>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <% for (int c = 0; c < values.length; c++) { %>
                                <td><%= values[c] %></td>
                            <% } %>
                        </tr>
                    </tbody>
                </table>
            </div>

            <h2>Field Descriptions</h2>
            <ul class="fields">
                <% for (int f = 0; f < fieldTitles.length; f++) { %>
                    <li><strong><%= fieldTitles[f] %>:</strong> <%= fieldDescriptions[f] %></li>
                <% } %>
            </ul>
        <% } %>

        <p>
            <a href="updateSelect.jsp">Update another movie</a> |
            <a href="index.jsp">Back to the home page</a>
        </p>

        <p class="footer">CSD 430 - Module 8 - Fernando Contreras</p>
    </div>
</body>
</html>
