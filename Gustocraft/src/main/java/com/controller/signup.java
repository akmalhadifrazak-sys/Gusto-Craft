package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.regex.Pattern;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/signup")
public class signup extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Validate password rules
    private boolean validatePassword(String password) {
        if (password == null) {
            return false;
        }
        // Password must be at least 8 characters, include a digit, uppercase, lowercase, and special character
        String passwordPattern = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=]).{8,}$";
        return Pattern.matches(passwordPattern, password);
    }

    // Validate email format
    private boolean validateEmail(String email) {
        if (email == null) {
            return false;
        }
        String emailPattern = "^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$";
        return Pattern.matches(emailPattern, email);
    }

    // Validate CAPTCHA
    private boolean validateCaptcha(String inputCaptcha, String sessionCaptcha) {
        return inputCaptcha != null && sessionCaptcha != null && inputCaptcha.equals(sessionCaptcha);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("pass");
        String confirmPassword = request.getParameter("re_pass");
        String captchaInput = request.getParameter("captchaInput");
        String sessionCaptcha = (String) request.getSession().getAttribute("captcha");

        // Validate CAPTCHA
        if (!validateCaptcha(captchaInput, sessionCaptcha)) {
            request.setAttribute("errorMessage", "Invalid CAPTCHA! Please try again.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // Validate email format
        if (!validateEmail(email)) {
            request.setAttribute("errorMessage", "Invalid email format! Please enter a valid email.");
            request.setAttribute("name", name); // Retain name for user convenience
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // Validate password complexity and match
        if (!validatePassword(password)) {
            request.setAttribute("errorMessage", "Password must be at least 8 characters long and include uppercase, lowercase, a digit, and a special character.");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("errorMessage", "Passwords do not match!");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // Proceed with database operation
        try {
            String dbUrl = "jdbc:mysql://127.0.0.1:3306/recipe_db?useTimezone=true&serverTimezone=UTC";
            String dbUser = "root";
            String dbPassword = "root";

            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPassword)) {
                String query = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
                try (PreparedStatement pst = con.prepareStatement(query)) {
                    pst.setString(1, name);
                    pst.setString(2, email);
                    pst.setString(3, password);

                    int rowCount = pst.executeUpdate();
                    if (rowCount > 0) {
                        request.setAttribute("successMessage", "Registration successful! Please login.");
                        request.getRequestDispatcher("signin.jsp").forward(request, response);
                    } else {
                        request.setAttribute("errorMessage", "Registration failed. Please try again.");
                        request.getRequestDispatcher("register.jsp").forward(request, response);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred during signup. Please try again later.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}