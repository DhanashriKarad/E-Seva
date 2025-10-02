package com.HealthServices;


import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import com.DbConnection.DbConnection;

/*@WebServlet("/FileUploadServlet")
@MultipartConfig*/
public class FileUploadServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get the file part from the request
            Part filePart = request.getPart("file");

            // Get the file name
            String fileName = getFileName(filePart);

            // Save the file data to the database
            saveFileToDatabase(fileName, filePart.getInputStream());

            response.getWriter().println("File uploaded successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("File upload failed!");
        }
    }

    private void saveFileToDatabase(String fileName, InputStream fileContent) {
       

        try {
        	Connection connection =DbConnection.connect();
        	
            // Insert file data into the database
            String sql = "INSERT INTO prescription_table (file_name, file_data) VALUES(?, ?)";
            PreparedStatement statement = connection.prepareStatement(sql);
          
            
            
            statement.setString(1, fileName);
            
            // Convert InputStream to byte array using ByteArrayOutputStream
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = fileContent.read(buffer)) != -1) {
                byteArrayOutputStream.write(buffer, 0, bytesRead);
            }

            // Set the byte array as a Blob
            statement.setBytes(2, byteArrayOutputStream.toByteArray());

            statement.executeUpdate();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        String[] tokens = contentDisposition.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf('=') + 1).trim().replace("\"", "");
            }
        }
        return "";
    }
}