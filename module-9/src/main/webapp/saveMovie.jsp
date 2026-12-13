<%--
  Name: Fernando Contreras
  Date: November 28, 2026
  Assignment: CSD 430 Module 7 - CRUD-CREATE and JavaBeans (Project Part 2)
  Purpose: Receive the form data, save the new movie through the JavaBean, then show the table of all movies.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException, beans.MovieBean" %>
<%
    request.setCharacterEncoding("UTF-8");

    // This page only works with a submitted form. Anyone who opens it directly goes back to the form.
    if (!"POST".equalsIgnoreCase(request.getMethod())) {
        response.sendRedirect("addMovie.jsp");
        return;
    }

    // Put the submitted values into the JavaBean
    MovieBean movieBean = new MovieBean();
    String errorMessage = "";

    movieBean.setTitle(request.getParameter("title"));
    movieBean.setDirector(request.getParameter("director"));
    movieBean.setGenre(request.getParameter("genre"));

    // The year and runtime arrive as text, so they must be converted to numbers first
    try {
        movieBean.setReleaseYear(Integer.parseInt(request.getParameter("releaseYear").trim()));
        movieBean.setRuntimeMinutes(Integer.parseInt(request.getParameter("runtimeMinutes").trim()));
    } catch (NumberFormatException | NullPointerException e) {
        errorMessage = "Release year and runtime must be whole numbers.";
    }

    // Check every value before anything is saved
    if (errorMessage.isEmpty()) {
        errorMessage = movieBean.validate();
    }

    // Save the record. The database creates the new movie_id key.
    int newMovieId = 0;
    if (errorMessage.isEmpty()) {
        try {
            newMovieId = movieBean.addMovie();
        } catch (SQLException e) {
            application.log("Could not add the movie to the database", e);
            errorMessage = "The movie could not be saved. Make sure MySQL is running and that "
                         + "the CSD430 database and its table exist.";
        }
    }

    if (!errorMessage.isEmpty()) {
        // Something was wrong: go back to the form with a message. The typed values stay in the boxes.
        request.setAttribute("errorMessage", errorMessage);
        request.getRequestDispatcher("addMovie.jsp").forward(request, response);
    } else {
        // Success: show the table of all movies. Redirecting here means that refreshing the
        // browser later does not submit the form (and add the movie) a second time.
        response.sendRedirect("allMovies.jsp?added=" + newMovieId);
    }
%>
