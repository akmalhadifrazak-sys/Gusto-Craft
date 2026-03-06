<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blog Recipes</title>
    <meta name="keywords" content="">
    <meta name="description" content="">
    <meta name="author" content="">
    
    <!-- Site Icons -->
    <link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon">
    <link rel="apple-touch-icon" href="images/apple-touch-icon.png">

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="css/bootstrap.min.css">    
	<!-- Site CSS -->
    <link rel="stylesheet" href="css/style.css">    
    <!-- Responsive CSS -->
    <link rel="stylesheet" href="css/responsive.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/custom.css">
    <!-- Icon CSS  -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <!-- Start header -->
    <header class="top-navbar">
        <nav class="navbar navbar-expand-lg navbar-light bg-light">
            <div class="container">
                <a class="navbar-brand" href="mainpage.jsp">
                    <img src="images/logo(1).png" alt="" />
                </a>
                <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbars-rs-food" aria-controls="navbars-rs-food" aria-expanded="false" aria-label="Toggle navigation">
                  <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbars-rs-food">
                    <ul class="navbar-nav ml-auto">
                        <li class="nav-item"><a class="nav-link" href="mainpage.jsp">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="recipes.jsp">Recipes</a></li>
                        <li class="nav-item"><a class="nav-link" href="recipebot.jsp">Recipe Bot</a></li>
                        <li class="nav-item active dropdown">
							<a class="nav-link dropdown-toggle" href="#" id="dropdown-a" data-toggle="dropdown">Blog</a>
							<div class="dropdown-menu" aria-labelledby="dropdown-a">
								<a class="dropdown-item" href="blog-details.jsp">Blog Recipes</a>
								<a class="dropdown-item" href="blog.jsp">My Blog</a>
							</div>
						</li>
                        <li class="nav-item"><a class="nav-link" href="about.jsp">About Us</a></li>
                        <li class="nav-item"><a class="nav-link" href="logout.jsp">Log out</a></li>
                    </ul>
                    <!-- Updated Profile Button -->
                    <a class="btn btn-outline-primary bi bi-person-circle" href="profile.jsp">
                        <i class="zmdi zmdi-account"></i> 
                        <% 
                        String username = (String) session.getAttribute("username"); 
                        if (username != null) { 
                            out.print(username); 
                        } else { 
                            out.print("Profile"); 
                        }
                        %>
                    </a>
                </div>
            </div>
        </nav>
    </header>
    <!-- End header -->

    <!-- Title Section -->
    <div class="all-page-title page-breadcrumb">
        <div class="container text-center">
            <div class="row">
                <div class="col-lg-12">
                    <h1>All Blogs</h1>
                </div>
            </div>
        </div>
    </div>
    <!-- End Title Section -->

    <!-- Blogs Display Section -->
    <div class="container mt-5">
        <div class="row">
            <% 
                String dbUrl = "jdbc:mysql://127.0.0.1:3306/recipe_db?useTimezone=true&serverTimezone=UTC";
                String dbUser = "root";
                String dbPassword = "root";

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    try (Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPassword)) {
                        String query = "SELECT * FROM blogs ORDER BY created_at DESC";
                        try (Statement stmt = con.createStatement(); ResultSet rs = stmt.executeQuery(query)) {
                            while (rs.next()) {
                                int id = rs.getInt("id");
                                String title = rs.getString("title");
                                String content = rs.getString("content");
                                String imagePath = rs.getString("image_path");
                                String author = rs.getString("author");
                                String createdAt = rs.getString("created_at");
            %>
            <div class="col-md-4">
                <div class="card mb-4">
                    <img class="card-img-top" src="<%= imagePath != null ? imagePath : "images/default.png" %>" alt="<%= title %>">
                    <div class="card-body">
                        <h5 class="card-title text-center"><%= title %></h5>
                        <p class="card-text">
                            <%= content.length() > 100 ? content.substring(0, 100) + "..." : content %>
                        </p>
                        <p><small>By: <%= author %></small></p>
                        <p><small>Posted on: <%= createdAt %></small></p>
                    </div>
                </div>
            </div>
            <% 
                            }
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
            %>
            <p class="text-danger text-center">Error loading blogs. Please try again later.</p>
            <% 
                }
            %>
        </div>
    </div>
    <!-- End Blogs Display Section -->

    <script src="js/jquery-3.6.0.min.js"></script>
    <script src="js/bootstrap.bundle.min.js"></script>
    <!-- ALL JS FILES -->
	<script src="js/jquery-3.2.1.min.js"></script>
	<script src="js/popper.min.js"></script>
	<script src="js/bootstrap.min.js"></script>
    <!-- ALL PLUGINS -->
	<script src="js/jquery.superslides.min.js"></script>
	<script src="js/images-loded.min.js"></script>
	<script src="js/isotope.min.js"></script>
	<script src="js/baguetteBox.min.js"></script>
	<script src="js/form-validator.min.js"></script>
    <script src="js/contact-form-script.js"></script>
    <script src="js/custom.js"></script>
</body>
</html>