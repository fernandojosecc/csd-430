<%--
  Name: Fernando Contreras
  Date: December 3, 2026
  Assignment: CSD 430 Module 8 - CRUD-UPDATE and JavaBeans (Project Part 3)
  Purpose: Show the chosen movie in a form with every field in an input box except the key, which cannot be changed.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException, beans.MovieBean" %>
<%
    request.setCharacterEncoding("UTF-8");

    MovieBean movieBean = new MovieBean();
    boolean found = false;
    String errorMessage = "";

    // If updateMovie.jsp sent the user back here, it set a message and the typed values are still in the request
    String sentBackMessage = (String) request.getAttribute("errorMessage");
    boolean sentBack = (sentBackMessage != null);

    // Check the submitted key, then ask the bean to read that record
    String selectedId = request.getParameter("movieId");
    if (selectedId == null || selectedId.trim().isEmpty()) {
        errorMessage = "No movie was selected. Please go back and choose an ID from the list.";
    } else {
        try {
            found = movieBean.loadMovie(Integer.parseInt(selectedId.trim()));
            if (!found) {
                errorMessage = "There is no movie with that ID in the database.";
            }
        } catch (NumberFormatException e) {
            errorMessage = "The selected ID was not a number. Please go back and choose an ID from the list.";
        } catch (SQLException e) {
            application.log("Could not read the selected movie from the database", e);
            errorMessage = "The movie could not be loaded. Make sure MySQL is running and that "
                         + "the CSD430 database and its table exist.";
        }
    }

    // Values for the boxes: what the user typed if they were sent back, otherwise what is in the database
    String titleValue = "";
    String directorValue = "";
    String yearValue = "";
    String genreValue = "";
    String runtimeValue = "";
    if (found) {
        if (sentBack) {
            titleValue = MovieBean.escapeHtml(request.getParameter("title"));
            directorValue = MovieBean.escapeHtml(request.getParameter("director"));
            yearValue = MovieBean.escapeHtml(request.getParameter("releaseYear"));
            genreValue = MovieBean.escapeHtml(request.getParameter("genre"));
            runtimeValue = MovieBean.escapeHtml(request.getParameter("runtimeMinutes"));
        } else {
            titleValue = MovieBean.escapeHtml(movieBean.getTitle());
            directorValue = MovieBean.escapeHtml(movieBean.getDirector());
            yearValue = String.valueOf(movieBean.getReleaseYear());
            genreValue = MovieBean.escapeHtml(movieBean.getGenre());
            runtimeValue = String.valueOf(movieBean.getRuntimeMinutes());
        }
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
    <title>Edit a Movie</title>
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
        <h1>Edit a Movie</h1>

        <% if (!found) { %>
            <p class="error"><%= errorMessage %></p>
        <% } else { %>
            <p class="description">
                You are editing the record for Movie ID <strong><%= movieBean.getMovieId() %></strong> in the
                <strong>fernando_movies_data</strong> table. Change any of the values below and click
                Update Movie. The Movie ID is the key for the record, so it can be seen but not changed.
            </p>

            <h2>Field Descriptions</h2>
            <ul class="fields">
                <% for (int f = 0; f < fieldTitles.length; f++) { %>
                    <li><strong><%= fieldTitles[f] %>:</strong> <%= fieldDescriptions[f] %></li>
                <% } %>
            </ul>

            <h2>Change the Values</h2>

            <% if (sentBack) { %>
                <p class="error"><%= sentBackMessage %></p>
            <% } %>

            <form action="updateMovie.jsp" method="post">
                <%-- The key is shown as plain text, not in an input box. The hidden field only tells the next page which record to update. --%>
                <div class="field">
                    <label>Movie ID (cannot be changed)</label>
                    <span class="key-value"><%= movieBean.getMovieId() %></span>
                    <input type="hidden" name="movieId" value="<%= movieBean.getMovieId() %>">
                </div>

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
                    <button type="submit">Update Movie</button>
                </div>
            </form>
        <% } %>

        <p>
            <a href="updateSelect.jsp">Choose a different movie</a> |
            <a href="index.jsp">Back to the home page</a>
        </p>

        <p class="footer">CSD 430 - Module 8 - Fernando Contreras</p>
    </div>
</body>
</html>
