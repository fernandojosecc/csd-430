/*
  Name: Fernando Contreras
  Date: December 9, 2026
  Assignment: CSD 430 Module 9 - CRUD-DELETE and JavaBeans (Project Part 4)
  Purpose: JavaBean that reads, adds, updates, and deletes movie records in the CSD430 database using JDBC.
*/
package beans;

import java.io.Serializable;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

// A JavaBean: public no-argument constructor, private fields, getters and setters, and Serializable.
// It also holds the code that talks to the database: READ (Modules 5 and 6), CREATE (Module 7),
// UPDATE (Module 8), and DELETE (Module 9).
public class MovieBean implements Serializable {

    private static final long serialVersionUID = 1L;

    // Database connection settings. The student1 user gets its permissions in SQL
    // (see fernandocreateTable.sql), not through this bean.
    private static final String DATABASE_URL =
            "jdbc:mysql://localhost:3306/CSD430?useSSL=false&allowPublicKeyRetrieval=true";
    private static final String DATABASE_USER = "student1";
    private static final String DATABASE_PASSWORD = "pass";
    private static final String TABLE_NAME = "fernando_movies_data";

    // The six fields of one movie record
    private int movieId;
    private String title;
    private String director;
    private int releaseYear;
    private String genre;
    private int runtimeMinutes;

    // Public no-argument constructor (required for a JavaBean)
    public MovieBean() {
    }

    // Getters and setters for each field
    public int getMovieId() {
        return movieId;
    }

    public void setMovieId(int movieId) {
        this.movieId = movieId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDirector() {
        return director;
    }

    public void setDirector(String director) {
        this.director = director;
    }

    public int getReleaseYear() {
        return releaseYear;
    }

    public void setReleaseYear(int releaseYear) {
        this.releaseYear = releaseYear;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public int getRuntimeMinutes() {
        return runtimeMinutes;
    }

    public void setRuntimeMinutes(int runtimeMinutes) {
        this.runtimeMinutes = runtimeMinutes;
    }

    // Field titles for the table headings, kept here so every page uses the same wording
    public String[] getFieldTitles() {
        return new String[] {"Movie ID", "Title", "Director", "Release Year", "Genre", "Runtime (Minutes)"};
    }

    // Description of each field, in the same order as the titles
    public String[] getFieldDescriptions() {
        return new String[] {
            "The unique key for the movie. The database adds it automatically when a record is saved.",
            "The name of the movie.",
            "The person or people who directed the movie.",
            "The year the movie was first released.",
            "The category the movie belongs to.",
            "How long the movie runs, in minutes."
        };
    }

    // The type of data each field holds, in the same order as the titles (shown in the table header)
    public String[] getFieldTypes() {
        return new String[] {"Whole number (key)", "Text", "Text", "Whole number", "Text", "Whole number"};
    }

    // The values of this movie in the same order as the field titles, with special
    // characters escaped so the data is always shown as text and never runs as HTML
    public String[] getDisplayValues() {
        return new String[] {
            String.valueOf(movieId),
            escapeHtml(title),
            escapeHtml(director),
            String.valueOf(releaseYear),
            escapeHtml(genre),
            String.valueOf(runtimeMinutes)
        };
    }

    // Replaces the characters that have a special meaning in HTML
    public static String escapeHtml(String text) {
        if (text == null) {
            return "";
        }
        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;")
                   .replace("'", "&#39;");
    }

    // Checks the values in this bean before they are saved.
    // Returns an empty string if everything is fine, otherwise a message for the user.
    public String validate() {
        if (title == null || title.trim().isEmpty() || title.trim().length() > 100) {
            return "Title is required and must be 100 characters or fewer.";
        }
        if (director == null || director.trim().isEmpty() || director.trim().length() > 100) {
            return "Director is required and must be 100 characters or fewer.";
        }
        if (releaseYear < 1888 || releaseYear > 2100) {
            return "Release year must be a year between 1888 and 2100.";
        }
        if (genre == null || genre.trim().isEmpty() || genre.trim().length() > 50) {
            return "Genre is required and must be 50 characters or fewer.";
        }
        if (runtimeMinutes < 1 || runtimeMinutes > 600) {
            return "Runtime must be a whole number of minutes between 1 and 600.";
        }
        return "";
    }

    // Opens a connection to the CSD430 database
    private Connection openConnection() throws SQLException {
        try {
            // Load the MySQL driver (the Connector/J jar must be in WEB-INF/lib)
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL driver not found. Add the Connector/J jar to WEB-INF/lib.", e);
        }
        return DriverManager.getConnection(DATABASE_URL, DATABASE_USER, DATABASE_PASSWORD);
    }

    // CREATE: adds the movie held in this bean as a new row. The database makes the
    // movie_id key (AUTO_INCREMENT), and the new key is stored in this bean and returned.
    public int addMovie() throws SQLException {
        // The ? marks are filled in by the PreparedStatement, which keeps user input out of the SQL text
        String sql = "INSERT INTO " + TABLE_NAME
                   + " (title, director, release_year, genre, runtime_minutes) VALUES (?, ?, ?, ?, ?)";

        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            statement.setString(1, title.trim());
            statement.setString(2, director.trim());
            statement.setInt(3, releaseYear);
            statement.setString(4, genre.trim());
            statement.setInt(5, runtimeMinutes);
            statement.executeUpdate();

            // Read back the key the database just created
            try (ResultSet keys = statement.getGeneratedKeys()) {
                if (keys.next()) {
                    movieId = keys.getInt(1);
                }
            }
        }
        return movieId;
    }

    // UPDATE: saves the title, director, year, genre, and runtime held in this bean over the
    // existing row whose key is movieId. The key itself is never changed.
    // Returns true if a movie with that key exists and false if it does not.
    public boolean updateMovie() throws SQLException {
        // The ? marks are filled in by the PreparedStatement, which keeps user input out of the SQL text
        String sql = "UPDATE " + TABLE_NAME
                   + " SET title = ?, director = ?, release_year = ?, genre = ?, runtime_minutes = ?"
                   + " WHERE movie_id = ?";

        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, title.trim());
            statement.setString(2, director.trim());
            statement.setInt(3, releaseYear);
            statement.setString(4, genre.trim());
            statement.setInt(5, runtimeMinutes);
            statement.setInt(6, movieId);

            if (statement.executeUpdate() > 0) {
                return true;
            }
        }
        // Nothing was changed. That is fine if the new values match the old ones,
        // so check that the key exists before saying the movie was not found.
        return new MovieBean().loadMovie(movieId);
    }

    // DELETE: removes the row whose key is movieId from the table.
    // Returns true if a row was deleted and false if there is no movie with that key.
    public boolean deleteMovie() throws SQLException {
        // The ? mark is filled in by the PreparedStatement, which keeps user input out of the SQL text
        String sql = "DELETE FROM " + TABLE_NAME + " WHERE movie_id = ?";

        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, movieId);
            return statement.executeUpdate() > 0;
        }
    }

    // READ (Modules 5 and 6): returns every movie_id (the key values) in the table, in order
    public List<Integer> getAllMovieIds() throws SQLException {
        List<Integer> movieIds = new ArrayList<Integer>();
        String sql = "SELECT movie_id FROM " + TABLE_NAME + " ORDER BY movie_id";

        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet results = statement.executeQuery()) {

            while (results.next()) {
                movieIds.add(results.getInt("movie_id"));
            }
        }
        return movieIds;
    }

    // READ (Modules 5 and 6): finds one movie by its key and fills this bean's fields with it.
    // Returns true if the movie was found and false if there is no movie with that key.
    public boolean loadMovie(int id) throws SQLException {
        String sql = "SELECT movie_id, title, director, release_year, genre, runtime_minutes "
                   + "FROM " + TABLE_NAME + " WHERE movie_id = ?";

        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, id);

            try (ResultSet results = statement.executeQuery()) {
                if (results.next()) {
                    setMovieId(results.getInt("movie_id"));
                    setTitle(results.getString("title"));
                    setDirector(results.getString("director"));
                    setReleaseYear(results.getInt("release_year"));
                    setGenre(results.getString("genre"));
                    setRuntimeMinutes(results.getInt("runtime_minutes"));
                    return true;
                }
            }
        }
        return false;
    }

    // READ: returns every movie in the table as a list of beans, ordered by key
    public List<MovieBean> getAllMovies() throws SQLException {
        List<MovieBean> movies = new ArrayList<MovieBean>();
        String sql = "SELECT movie_id, title, director, release_year, genre, runtime_minutes "
                   + "FROM " + TABLE_NAME + " ORDER BY movie_id";

        // try-with-resources closes the connection, statement, and results automatically
        try (Connection connection = openConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet results = statement.executeQuery()) {

            while (results.next()) {
                MovieBean movie = new MovieBean();
                movie.setMovieId(results.getInt("movie_id"));
                movie.setTitle(results.getString("title"));
                movie.setDirector(results.getString("director"));
                movie.setReleaseYear(results.getInt("release_year"));
                movie.setGenre(results.getString("genre"));
                movie.setRuntimeMinutes(results.getInt("runtime_minutes"));
                movies.add(movie);
            }
        }
        return movies;
    }
}
