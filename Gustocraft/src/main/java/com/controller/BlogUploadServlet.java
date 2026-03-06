package com.controller;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/uploadBlog")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50   // 50MB
)
public class BlogUploadServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        Part filePart = request.getPart("image");
        String author = (String) request.getSession().getAttribute("username");

        if (author == null) {
            author = "Anonymous";
        }

        if (title == null || title.trim().isEmpty() || content == null || content.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Title and content are required.");
            request.getRequestDispatcher("blog.jsp").forward(request, response);
            return;
        }

        String fileName = null;
        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        if (filePart != null && filePart.getSize() > 0) {
            String originalFileName = filePart.getSubmittedFileName();
            fileName = UUID.randomUUID().toString() + "_" + originalFileName;
            filePart.write(uploadPath + File.separator + fileName);
        }

        try {
            String dbUrl = "jdbc:mysql://127.0.0.1:3306/recipe_db?useTimezone=true&serverTimezone=UTC";
            String dbUser = "root";
            String dbPassword = "root";

            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPassword)) {
                String query = "INSERT INTO blogs (title, content, image_path, author) VALUES (?, ?, ?, ?)";
                try (PreparedStatement pst = con.prepareStatement(query)) {
                    pst.setString(1, title);
                    pst.setString(2, content);
                    pst.setString(3, fileName != null ? UPLOAD_DIR + "/" + fileName : null);
                    pst.setString(4, author);

                    int rowCount = pst.executeUpdate();
                    if (rowCount > 0) {
                        request.setAttribute("successMessage", "Blog uploaded successfully!");
                        request.getRequestDispatcher("blog.jsp").forward(request, response);
                    } else {
                        request.setAttribute("errorMessage", "Failed to upload blog. Please try again.");
                        request.getRequestDispatcher("blog.jsp").forward(request, response);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while uploading the blog. Please try again later.");
            request.getRequestDispatcher("blog.jsp").forward(request, response);
        }
    }
}