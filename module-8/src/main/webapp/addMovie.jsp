<%--
  Name: Fernando Contreras
  Date: November 28, 2026
  Assignment: CSD 430 Module 7 - CRUD-CREATE and JavaBeans (Project Part 2)
  Purpose: Show the form that collects the data for a new movie record.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="beans.MovieBean" %>
<%
    // Field titles and descriptions come from the bean so every page uses the same wording
    MovieBean movieBean = new MovieBean();
    String[] fieldTitles = movieBean.getFieldTitles();
    String[] fieldDescriptions = movieBean.getFieldDescriptions();

    // If saveMovie.jsp sent the user back here, show its message and keep what they typed.
    String errorMessage = (String) request.getAttribute("errorMessage");
    if (errorMessage == null) {
        errorMessage = "";
    }
    String titleValue = MovieBean.escapeHtml(request.getParameter("title"));
    String directorValue = MovieBean.escapeHtml(request.getParameter("director"));
    String yearValue = MovieBean.escapeHtml(request.getParameter("releaseYear"));
    String genreValue = MovieBean.escapeHtml(request.getParameter("genre"));
    String runtimeValue = MovieBean.escapeHtml(request.getParameter("runtimeMinutes"));
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Add a Movie</title>
    <%-- Fallback styles: keep the page readable if style.css cannot be found. The external sheet below adds the full design. --%>
    <style>
        body { font-family: Arial, sans-serif; background-color: #eef3f9; margin: 0; padding: 24px; }
        .page { max-width: 960px; margin: 0 auto; background-color: #ffffff; padding: 24px 32px; }
        h1, h2 { color: #1f4e79; }
        label { display: block; font-weight: bold; margin-top: 12px; }
        input { padding: 8px; width: 100%; max-width: 360px; box-sizing: border-box; }
    </style>
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <div class="page">
        <h1>Add a Movie</h1>

        <p class="description">
            This form adds a new record to the <strong>fernando_movies_data</strong> table in the
            CSD430 database. Fill in all five boxes and click Save Movie. The Movie ID is
            created by the database when the record is saved, so it is not on the form.
        </p>

        <h2>Field Descriptions</h2>
        <p>Each movie record in the table has <%= fieldTitles.length %> fields:</p>
        <ul class="fields">
            <% for (int f = 0; f < fieldTitles.length; f++) { %>
                <li><strong><%= fieldTitles[f] %>:</strong> <%= fieldDescriptions[f] %></li>
            <% } %>
        </ul>

        <h2>New Movie</h2>

        <% if (!errorMessage.isEmpty()) { %>
            <p class="error"><%= errorMessage %></p>
        <% } %>

        <form action="saveMovie.jsp" method="post">
            <div class="field">
                <label for="title">Title</label>
                <input type="text" id="title" name="title" maxlength="100" required value="<%= titleValue %>">
            </div>

            <div class="field">
                <label for="director">Director</label>
                <input type="text" id="director" name="director" maxlength="100" required value="<%= directorValue %>">
            </div>

            <div class="field">
                <label for="releaseYear">Release Year</label>
                <input type="number" id="releaseYear" name="releaseYear" min="1888" max="2100" required value="<%= yearValue %>">
            </div>

            <div class="field">
                <label for="genre">Genre</label>
                <input type="text" id="genre" name="genre" maxlength="50" required value="<%= genreValue %>">
            </div>

            <div class="field">
                <label for="runtimeMinutes">Runtime (Minutes)</label>
                <input type="number" id="runtimeMinutes" name="runtimeMinutes" min="1" max="600" required value="<%= runtimeValue %>">
            </div>

            <div class="buttons">
                <button type="submit">Save Movie</button>
            </div>
        </form>

        <p>
            <a href="allMovies.jsp">View all movies</a> |
            <a href="index.jsp">Back to the home page</a>
        </p>

        <p class="footer">CSD 430 - Module 7 - Fernando Contreras</p>
    </div>
</body>
</html>
