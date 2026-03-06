<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="javax.servlet.http.HttpSession"%>
<%@page import="java.sql.*"%>
<%
    // Session check to prevent unauthorized access
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("signin.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");

    // Database connection variables
    String url = "jdbc:mysql://localhost:3306/recipe_db";
    String user = "root";
    String password = "root";

    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    String name = "", email = "", dob = "", status = "FREE";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);
        String query = "SELECT name, email, dob FROM users WHERE id = 1"; // Assuming user ID = 1
        stmt = conn.prepareStatement(query);
        rs = stmt.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            email = rs.getString("email");
            dob = rs.getString("dob");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="css/dashboard.css">
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #6a4c9c;
            color: white;
        }

        /* Parent Flex Container */
        .d-flex {
            display: flex;
            height: 100vh; /* Full viewport height */
            margin: 0;
            overflow: hidden;
        }

        /* Sidebar Styling */
        .sidebar {
            width: 250px;
            background-color: #ffdab9; /* Peach color */
            color: #5a4630; /* Brown color */
            flex-shrink: 0; /* Prevent collapsing */
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .sidebar-header,
        .sidebar-footer {
            padding: 20px;
            border-bottom: 1px solid #ddbea9;
        }

        .sidebar-nav a {
            display: block;
            padding: 15px 20px;
            color: #5a4630;
            text-decoration: none;
            transition: background-color 0.3s ease, color 0.3s ease;
        }

        .sidebar-nav a:hover,
        .sidebar-nav a.active {
            background-color: #ff4500;
            color: #fff;
        }

        /* Main Content Styling */
        .main-content {
            flex: 1; /* Take up the remaining space */
            padding: 20px;
            overflow-y: auto; /* Enable scrolling if content overflows */
        }

        .main-content h1 {
            margin-top: 0;
        }

        .card {
            background-color: #7f5a93;
            border: 1px solid #5e3e8c;
            margin-bottom: 20px;
            padding: 15px;
        }

        .card-header {
            background-color: #5e3e8c;
            padding: 10px;
            color: white;
            font-size: 1.2em;
        }

        .card-body {
            padding: 10px;
        }

        .img-thumbnail {
            max-width: 100%;
            border-radius: 50%;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .d-flex {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                height: auto;
            }

            .main-content {
                margin-left: 0;
            }
        }
    </style>
</head>
<body>
    <div class="d-flex">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="sidebar-header">
                <img src="" alt="GustoCraft">
                <h4>GustoCraft</h4>
            </div>
            <div class="sidebar-nav">
                <a href="dashboard.jsp"><i class="bi bi-chat-square-text-fill"></i> Create</a>
                <a href="aboutus.jsp"><i class="bi bi-info-square"></i> About Us</a>
                <a href="profile.jsp" class="active"><i class="bi bi-person-circle"></i> Profile</a>
                <a href="logout.jsp"><i class="bi bi-door-open"></i> Log Out</a>
            </div>
            <div class="sidebar-footer">
                <img src="profile-picture.png" alt="Profile Picture">
                <h4><%= username %></h4>
            </div>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <h1>Welcome, <%= username %>!</h1>
            <div class="card">
                <div class="card-header">
                    <h4>Our Little Chef</h4>
                    <a href="update_profile.jsp" class="btn btn-light btn-sm">Update Profile</a>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-3 text-center">
    					<img src="https://static.vecteezy.com/system/resources/previews/007/786/822/non_2x/chef-or-cook-in-simple-flat-personal-profile-icon-or-symbol-people-concept-illustration-vector.jpg" 
        				alt="User Profile Picture" class="img-thumbnail rounded-circle" style="max-width: 150px; height: auto;">
						</div>
                        <div class="col-md-9">
                            <h5>Hi, <%= name %></h5>
                            <p><strong>Username:</strong> <%= username %></p>
                            <p><strong>Email:</strong> <%= email %></p>
                            <p><strong>Date of Birth:</strong> <%= dob %></p>
                            <p><strong>Status:</strong> <%= status %></p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    <h4>Your Previous Recipes</h4>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-3 text-center">
                            <img src="https://via.placeholder.com/150" alt="Recipe Picture" class="img-thumbnail">
                        </div>
                        <div class="col-md-9">
                            <h5>Recipe Name</h5>
                            <p><strong>Ingredients:</strong> Example ingredients</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>




