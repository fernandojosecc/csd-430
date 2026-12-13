<%--
  Name: Fernando Contreras
  Date: December 3, 2026
  Assignment: CSD 430 Module 8 - CRUD-UPDATE and JavaBeans (Project Part 3)
  Purpose: Receive the edited values, save them through the JavaBean, then show the updated record.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException, beans.MovieBean" %>
<%
    request.setCharacterEncoding("UTF-8");

    // This page only works with a submitted form. Anyone who opens it directly goes back to the start.
    if (!"POST".equalsIgnoreCase(request.getMethod())) {
        response.sendRedirect("updateSelect.jsp");
        return;
    }

    // Put the submitted values into the JavaBean
    MovieBean movieBean = new MovieBean();
    String errorMessage = "";

    movieBean.setTitle(request.getParameter("title"));
    movieBean.setDirector(request.getParameter("director"));
    movieBean.setGenre(request.getParameter("genre"));

    // The key, year, and runtime arrive as text, so they must be converted to numbers first
    try {
        movieBean.setMovieId(Integer.parseInt(request.getParameter("movieId").trim()));
        movieBean.setReleaseYear(Integer.parseInt(request.getParameter("releaseYear").trim()));
        movieBean.setRuntimeMinutes(Integer.parseInt(request.getParameter("runtimeMinutes").trim()));
    } catch (NumberFormatException | NullPointerException e) {
        errorMessage = "The Movie ID, release year, and runtime must be whole numbers.";
    }

    // Check every value before anything is saved
    if (errorMessage.isEmpty()) {
        errorMessage = movieBean.validate();
    }

    // Save the changes to the existing record
    boolean updated = false;
    if (errorMessage.isEmpty()) {
        try {
            updated = movieBean.updateMovie();
            if (!updated) {
                errorMessage = "There is no movie with that ID in the database, so nothing was updated.";
            }
        } catch (SQLException e) {
            application.log("Could not update the movie in the database", e);
            errorMessage = "The movie could not be updated. Make sure MySQL is running and that "
                         + "the CSD430 database and its table exist.";
        }
    }

    if (!updated) {
        // Something was wrong: go back to the edit form with a message. The typed values stay in the boxes.
        request.setAttribute("errorMessage", errorMessage);
        request.getRequestDispatcher("editMovie.jsp").forward(request, response);
    } else {
        // Success: show the updated record. Redirecting here means that refreshing the
        // browser later does not submit the form a second time.
        response.sendRedirect("movieUpdated.jsp?id=" + movieBean.getMovieId());
    }
%>
