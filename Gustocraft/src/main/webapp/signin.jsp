<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Sign In</title>
    <!-- Font Icon -->
    <link rel="stylesheet" href="fonts/material-icon/css/material-design-iconic-font.min.css">
    <!-- Main css -->
    <link rel="stylesheet" href="css/style-login.css">
    <style>
     	body {
        	background-image: url('images/bgsignup(4).jpg'); /* Replace with your image path */
        	background-size: cover; /* Ensures the image covers the entire screen */
        	background-position: center; /* Centers the image */
        	background-attachment: fixed; /* Keeps the background fixed when scrolling */
        	font-family: 'Poppins', sans-serif;
    	}
    	.header-box {
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            background-color: rgba(255, 255, 255, 0.8); /* Slightly transparent background */
            border-radius: 8px;
            margin: 20px auto;
            max-width: 500px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }
        .header-box img {
            width: 85px; /* Logo size */
            height: 80px;
            margin-right: 15px;
        }
        .header-box h1 {
            font-family: 'Cinzel Decorative', 'Playfair Display', serif;
            font-size: 32px; /* Increase font size for premium feel */
            font-weight: bold;
            color: #2c3e50; /* Elegant dark shade */
            letter-spacing: 2px; /* Spaced-out letters for luxury style */
            margin: 0;
            text-transform: uppercase; /* Premium text styling */
        }
    </style>
</head>
<body>
<!-- Top Logo and Title -->
    <div class="header-box">
        <img src="images/logo(1).png" alt="GUSTOCRAFT Logo"> <!-- Replace with your logo path -->
        <h1>GUSTOCRAFT</h1>
    </div>
    <div class="main">
        <section class="sign-in">
            <div class="container">
                <div class="signin-content">
                    <div class="signin-image">
                        <figure><img src="images/signin-image(2).jpg" alt="sign in image"></figure>
                        <a href="register.jsp" class="signup-image-link">Create an account</a>
                    </div>
                    <div class="signin-form">
                        <h2 class="form-title">Sign In</h2>
                        <% if (request.getAttribute("errorMessage") != null) { %>
    <p style="color:red;"><%= request.getAttribute("errorMessage") %></p>
<% } %>
<% if (request.getAttribute("successMessage") != null) { %>
    <p style="color:green;"><%= request.getAttribute("successMessage") %></p>
<% } %>
                        <form method="POST" class="register-form" id="login-form" action="SigninServlet">
                            <div class="form-group">
                                <label for="your_name"><i class="zmdi zmdi-account material-icons-name"></i></label>
                                <input type="text" name="your_name" id="your_name" placeholder="Your Name" required/>
                            </div>
                            <div class="form-group">
                                <label for="your_pass"><i class="zmdi zmdi-lock"></i></label>
                                <input type="password" name="your_pass" id="your_pass" placeholder="Password" required/>
                            </div>                           
                            <div class="form-group form-button">
                                <input type="submit" name="signin" id="signin" class="form-submit" value="Log in"/>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </section>
    </div>
</body>
</html>
