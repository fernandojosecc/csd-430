<%--
  Name: Fernando Contreras
  Date: December 9, 2026
  Assignment: CSD 430 Module 9 - CRUD-DELETE and JavaBeans (Project Part 4)
  Purpose: Receive the chosen key, delete that record through the JavaBean, then return to the table of what is left.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.SQLException, beans.MovieBean" %>
<%
    request.setCharacterEncoding("UTF-8");

    // This page only works with a submitted form. Anyone who opens it directly goes back to the table.
    if (!"POST".equalsIgnoreCase(request.getMethod())) {
        response.sendRedirect("deleteMovie.jsp");
        return;
    }

    // Put the submitted key into the JavaBean
    MovieBean movieBean = new MovieBean();
    String errorMessage = "";

    // The key arrives as text, so it must be converted to a number first
    try {
        movieBean.setMovieId(Integer.parseInt(request.getParameter("movieId").trim()));
    } catch (NumberFormatException | NullPointerException e) {
        errorMessage = "No movie was selected. Please choose a Movie ID from the list.";
    }

    // Delete the record
    boolean deleted = false;
    if (errorMessage.isEmpty()) {
        try {
            deleted = movieBean.deleteMovie();
            if (!deleted) {
                errorMessage = "There is no movie with that ID in the database, so nothing was deleted.";
            }
        } catch (SQLException e) {
            application.log("Could not delete the movie from the database", e);
            errorMessage = "The movie could not be deleted. Make sure MySQL is running and that "
                         + "the CSD430 database and its table exist.";
        }
    }

    if (!deleted) {
        // Something was wrong: go back to the table with a message
        request.setAttribute("errorMessage", errorMessage);
        request.getRequestDispatcher("deleteMovie.jsp").forward(request, response);
    } else {
        // Success: show the table of the records that are left. Redirecting here means that
        // refreshing the browser later does not submit the form a second time.
        response.sendRedirect("deleteMovie.jsp?deleted=" + movieBean.getMovieId());
    }
%>
