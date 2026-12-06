package util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/** JDBC central configuration. Edit src/main/resources/dbconnect.properties. */
public final class Database {
    private static final Properties CONFIG = new Properties();
    private static final String URL;
    private static final String USER;
    private static final String PASSWORD;

    static {
        try (InputStream input = Database.class.getClassLoader().getResourceAsStream("dbconnect.properties")) {
            if (input == null) throw new IllegalStateException("Thiếu src/main/resources/dbconnect.properties");
            CONFIG.load(input);
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        } catch (IOException | ClassNotFoundException e) {
            throw new ExceptionInInitializerError(e);
        }
        String host = get("db.host", "localhost");
        String port = get("db.port", "1433");
        String name = get("db.name", "MEDNEX");
        URL = "jdbc:sqlserver://" + host + ":" + port
                + ";databaseName=" + name
                + ";encrypt=" + get("db.encrypt", "true")
                + ";trustServerCertificate=" + get("db.trustServerCertificate", "true")
                + ";integratedSecurity=" + get("db.integratedSecurity", "false") + ";";
        USER = get("db.user", "sa");
        PASSWORD = System.getenv().getOrDefault("MEDNEX_DB_PASSWORD", CONFIG.getProperty("db.password", ""));
    }

    private Database() {}

    private static String get(String key, String fallback) {
        String value = CONFIG.getProperty(key, fallback).trim();
        return value.isEmpty() ? fallback : value;
    }

    public static Connection getConnection() throws SQLException {
        if (Boolean.parseBoolean(get("db.integratedSecurity", "false"))) {
            return DriverManager.getConnection(URL);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    public static boolean isConfigured() { return true; }

    public static boolean testConnection() {
        try (Connection ignored = getConnection()) { return true; }
        catch (SQLException e) { return false; }
    }
}
