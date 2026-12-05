<%--
  Name: Fernando Contreras
  Date: November 28, 2026
  Assignment: CSD 430 Module 7 - CRUD-CREATE and JavaBeans (Project Part 2)
  Purpose: Display every record in the fernando_movies_data table, with the newly added movie highlighted.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException, java.util.ArrayList, java.util.List, beans.MovieBean" %>
<%
    // Ask the JavaBean for every movie in the table
    MovieBean movieBean = new MovieBean();
    List<MovieBean> movies = new ArrayList<MovieBean>();
    String errorMessage = "";

    try {
        movies = movieBean.getAllMovies();
    } catch (SQLException e) {
        application.log("Could not read the movies from the database", e);
        errorMessage = "The movies could not be loaded. Make sure MySQL is running and that "
                     + "the CSD430 database and its table exist.";
    }

    // saveMovie.jsp adds ?added=<key> to the address so the new row can be highlighted
    int addedId = 0;
    try {
        addedId = Integer.parseInt(request.getParameter("added"));
    } catch (NumberFormatException e) {
        addedId = 0;
    }

    // Field titles and descriptions come from the bean so every page uses the same wording
    String[] fieldTitles = movieBean.getFieldTitles();
    String[] fieldDescriptions = movieBean.getFieldDescriptions();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>All Movies</title>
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
        <h1>All Movies</h1>

        <% if (addedId > 0) { %>
            <p class="success">The movie was saved. The database gave it Movie ID <strong><%= addedId %></strong>, and its row is highlighted below.</p>
        <% } %>

        <p class="description">
            This page shows every record in the <strong>fernando_movies_data</strong> table of the
            CSD430 database, read through a JavaBean. The newest movie is at the bottom.
        </p>

        <% if (!errorMessage.isEmpty()) { %>
            <p class="error"><%= errorMessage %></p>
        <% } else { %>
            <h2>Movie Records</h2>
            <p>The table has <strong><%= movies.size() %></strong> records. Each column is one field, and the column headings are the field titles.</p>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <% for (int h = 0; h < fieldTitles.length; h++) { %>
                                <th><%= fieldTitles[h] %></th>
                            <% } %>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (MovieBean movie : movies) { %>
                            <% String[] values = movie.getDisplayValues(); %>
                            <tr<%= movie.getMovieId() == addedId ? " class=\"new\"" : "" %>>
                                <% for (int c = 0; c < values.length; c++) { %>
                                    <td><%= values[c] %></td>
                                <% } %>
                            </tr>
                        <% } %>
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
            <a href="addMovie.jsp">Add another movie</a> |
            <a href="index.jsp">Back to the home page</a>
        </p>

        <p class="footer">CSD 430 - Module 7 - Fernando Contreras</p>
    </div>
</body>
</html>
