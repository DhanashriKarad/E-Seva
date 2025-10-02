package com.HealthServices;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.DbConnection.DbConnection;

/*
@WebServlet("/FileDownloadServlet")*/
public class FileDownloadServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int fileId = Integer.parseInt(request.getParameter("id"));

       

        try {
        	
        Connection connection = DbConnection.connect();
            String sql = "SELECT file_name, file_data FROM files WHERE id = ?";
            try (PreparedStatement statement = connection.prepareStatement(sql)) {
                statement.setInt(1, fileId);

                try (ResultSet resultSet = statement.executeQuery()) {
                    if (resultSet.next()) {
                        // Retrieve file information
                        String fileName = resultSet.getString("file_name");
                        byte[] fileBytes = resultSet.getBytes("file_data");

                        // Set the content type and header attributes for the response
                        response.setContentType("application/pdf");
                        response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");

                        // Copy the file content to the response output stream
                        try (OutputStream outputStream = response.getOutputStream()) {
                            outputStream.write(fileBytes);
                        }
                    } else {
                        response.getWriter().println("File not found!");
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error downloading file!");
        }
    }
}