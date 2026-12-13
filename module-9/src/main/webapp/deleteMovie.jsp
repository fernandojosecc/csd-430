<%--
  Name: Fernando Contreras
  Date: December 9, 2026
  Assignment: CSD 430 Module 9 - CRUD-DELETE and JavaBeans (Project Part 4)
  Purpose: Show every movie in a table, with a drop-down of the keys so the user can pick a record to delete.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException, java.util.ArrayList, java.util.List, beans.MovieBean" %>
<%
    // Ask the JavaBean for every movie that is still in the table
    MovieBean movieBean = new MovieBean();
    List<MovieBean> movies = new ArrayList<MovieBean>();
    String errorMessage = "";

    try {
        movies = movieBean.getAllMovies();
    } catch (SQLException e) {
        // Write the details to the server log and show a friendly message on the page
        application.log("Could not read the movies from the database", e);
        errorMessage = "The movies could not be loaded. Make sure MySQL is running and that "
                     + "the CSD430 database and its table exist.";
    }

    // removeMovie.jsp adds ?deleted=<key> to the address after it deletes a record,
    // or sets a message and sends the user back here if something went wrong
    int deletedId = 0;
    try {
        deletedId = Integer.parseInt(request.getParameter("deleted"));
    } catch (NumberFormatException e) {
        deletedId = 0;
    }
    String sentBackMessage = (String) request.getAttribute("errorMessage");

    // Field titles, types, and descriptions come from the bean so every page uses the same wording
    String[] fieldTitles = movieBean.getFieldTitles();
    String[] fieldTypes = movieBean.getFieldTypes();
    String[] fieldDescriptions = movieBean.getFieldDescriptions();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Delete a Movie</title>
    <%-- Fallback styles: keep the page readable if style.css cannot be found. The external sheet below adds the full design. --%>
    <style>
        body { font-family: Arial, sans-serif; background-color: #eef3f9; margin: 0; padding: 24px; }
        .page { max-width: 960px; margin: 0 auto; background-color: #ffffff; padding: 24px 32px; }
        h1, h2 { color: #1f4e79; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #c9d6e6; padding: 8px 12px; text-align: left; }
        th { background-color: #1f4e79; color: #ffffff; }
        label { display: block; font-weight: bold; margin-top: 12px; }
    </style>
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <div class="page">
        <h1>Delete a Movie</h1>

        <% if (deletedId > 0) { %>
            <p class="success">The record for Movie ID <strong><%= deletedId %></strong> was deleted. The table below shows the records that are left.</p>
        <% } %>

        <% if (sentBackMessage != null) { %>
            <p class="error"><%= sentBackMessage %></p>
        <% } %>

        <p class="description">
            This page shows every record in the <strong>fernando_movies_data</strong> table of the
            CSD430 database, read through a JavaBean. To delete a record, choose its Movie ID from the
            list and click Delete Movie. The page then shows the records that are left.
        </p>

        <% if (!errorMessage.isEmpty()) { %>
            <p class="error"><%= errorMessage %></p>
        <% } else { %>
            <h2>Movie Records</h2>
            <p>The table has <strong><%= movies.size() %></strong> records. Each column is one field. The column headings show each field's title and the type of data it holds.</p>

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
                        <% for (MovieBean movie : movies) { %>
                            <% String[] values = movie.getDisplayValues(); %>
                            <tr>
                                <% for (int c = 0; c < values.length; c++) { %>
                                    <td><%= values[c] %></td>
                                <% } %>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>

            <h2>Choose a Record to Delete</h2>

            <% if (movies.isEmpty()) { %>
                <p class="note">There are no records left to delete. Run the populate script (fernandopopulateTable.sql) to add the movies back.</p>
            <% } else { %>
                <form action="removeMovie.jsp" method="post">
                    <div class="field">
                        <label for="movieId">Movie ID</label>
                        <select id="movieId" name="movieId" required>
                            <option value="">Choose an ID</option>
                            <% for (MovieBean movie : movies) { %>
                                <option value="<%= movie.getMovieId() %>"><%= movie.getMovieId() %></option>
                            <% } %>
                        </select>
                    </div>

                    <div class="buttons">
                        <button type="submit" class="danger">Delete Movie</button>
                    </div>
                </form>
            <% } %>

            <h2>Field Descriptions</h2>
            <ul class="fields">
                <% for (int f = 0; f < fieldTitles.length; f++) { %>
                    <li><strong><%= fieldTitles[f] %>:</strong> <%= fieldDescriptions[f] %></li>
                <% } %>
            </ul>
        <% } %>

        <p><a href="index.jsp">Back to the home page</a></p>

        <p class="footer">CSD 430 - Module 9 - Fernando Contreras</p>
    </div>
</body>
</html>
