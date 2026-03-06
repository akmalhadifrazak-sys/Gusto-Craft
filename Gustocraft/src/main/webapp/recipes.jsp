<%@ page import="java.net.URL, java.net.HttpURLConnection, java.io.BufferedReader, java.io.InputStreamReader, java.lang.StringBuilder" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    
    <!-- Mobile Metas -->
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Site Metas -->
    <title>Recipe Finder</title>  
    <meta name="keywords" content="">
    <meta name="description" content="">
    <meta name="author" content="">
    
    <!-- Site Icons -->
    <link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon">
    <link rel="apple-touch-icon" href="images/apple-touch-icon.png">

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <!-- Site CSS -->
    <link rel="stylesheet" href="css/style.css">    
    <!-- Responsive CSS -->
    <link rel="stylesheet" href="css/responsive.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/custom.css">
    <!-- Icon CSS  -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <!-- Custom CSS -->
    <style>
        body {
            background-color: #f8f9fa;
        }
        .search-container {
            margin-top: 50px;
        }
        .search-box {
            max-width: 600px;
            margin: 0 auto;
        }
        .results-container {
            margin-top: 30px;
        }
        .card-container {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
        }
        .recipe-card {
            width: 18rem;
            cursor: pointer;
        }
    </style>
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
						<li class="nav-item active"><a class="nav-link" href="recipes.jsp">Recipes</a></li>
						<li class="nav-item"><a class="nav-link" href="recipebot.jsp">Recipe Bot</a></li>
						<li class="nav-item dropdown">
							<a class="nav-link dropdown-toggle" href="#" id="dropdown-a" data-toggle="dropdown">Blog</a>
							<div class="dropdown-menu" aria-labelledby="dropdown-a">
								<a class="dropdown-item" href="blog-details.jsp">Blog recipes</a>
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
                    <h1>Recipe Finder</h1>
                </div>
            </div>
        </div>
    </div>

    <!-- Search Container -->
    <div class="container search-container">
        <form method="get" class="search-box">
            <div class="input-group">
                <input type="text" class="form-control" name="ingredient" placeholder="Enter main ingredient..." required>
                <button type="submit" class="btn btn-primary">Search</button>
            </div>
        </form>
    </div>

    <!-- Results Container -->
    <div class="container results-container">
        <%
            String ingredient = request.getParameter("ingredient");
            if (ingredient != null && !ingredient.isEmpty()) {
                String apiUrl = "https://www.themealdb.com/api/json/v1/1/search.php?s=" + ingredient;

                try {
                    URL url = new URL(apiUrl);
                    HttpURLConnection conn = (HttpURLConnection) url.openConnection();
                    conn.setRequestMethod("GET");
                    conn.setRequestProperty("Accept", "application/json");

                    if (conn.getResponseCode() == 200) {
                        BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                        StringBuilder apiResponse = new StringBuilder();
                        String inputLine;

                        while ((inputLine = in.readLine()) != null) {
                            apiResponse.append(inputLine);
                        }
                        in.close();

                        String responseString = apiResponse.toString();
                        if (responseString.contains("\"meals\":")) {
                            out.print("<div class='card-container'>");

                            String[] meals = responseString.split("\\{\"idMeal\":");
                            for (int i = 1; i < meals.length; i++) {
                                String mealBlock = meals[i];

                                String mealName = mealBlock.split("\"strMeal\":\"")[1].split("\"")[0];
                                String mealCategory = mealBlock.split("\"strCategory\":\"")[1].split("\"")[0];
                                String instructions = mealBlock.split("\"strInstructions\":\"")[1].split("\"")[0].replace("\\n", "<br>");
                                String imageUrl = mealBlock.split("\"strMealThumb\":\"")[1].split("\"")[0];

                                // Card with modal trigger
                                out.print("<div class='card recipe-card' data-bs-toggle='modal' data-bs-target='#modal-" + i + "'>");
                                out.print("<img src='" + imageUrl + "' class='card-img-top' alt='" + mealName + "'>");
                                out.print("<div class='card-body'>");
                                out.print("<h5 class='card-title text-center'>" + mealName + "</h5>");
                                out.print("</div>");
                                out.print("</div>");

                                // Modal for full recipe details
                                out.print("<div class='modal fade' id='modal-" + i + "' tabindex='-1' aria-labelledby='modalLabel-" + i + "' aria-hidden='true'>");
                                out.print("<div class='modal-dialog modal-dialog-centered'>");
                                out.print("<div class='modal-content'>");
                                out.print("<div class='modal-header'>");
                                out.print("<h5 class='modal-title' id='modalLabel-" + i + "'>" + mealName + "</h5>");
                                out.print("<button type='button' class='btn-close' data-bs-dismiss='modal' aria-label='Close'></button>");
                                out.print("</div>");
                                out.print("<div class='modal-body'>");
                                out.print("<img src='" + imageUrl + "' class='img-fluid mb-3' alt='" + mealName + "'>");
                                out.print("<p><strong>Category:</strong> " + mealCategory + "</p>");
                                out.print("<p><strong>Instructions:</strong><br>" + instructions + "</p>");
                                out.print("</div>");
                                out.print("<div class='modal-footer'>");
                                out.print("<button type='button' class='btn btn-secondary' data-bs-dismiss='modal'>Close</button>");
                                out.print("</div>");
                                out.print("</div>");
                                out.print("</div>");
                                out.print("</div>");
                            }

                            out.print("</div>");
                        } else {
                            out.print("<p class='text-center text-danger'>No recipes found for the given ingredient.</p>");
                        }
                    } else {
                        out.print("<p class='text-center text-danger'>Error: Unable to fetch data from the API. HTTP Code: " + conn.getResponseCode() + "</p>");
                    }
                    conn.disconnect();
                } catch (Exception e) {
                    out.print("<p class='text-center text-danger'>Error: " + e.getMessage() + "</p>");
                }
            }
        %>
    </div>
    <!-- End of result-container -->
	
	<!-- Start Contact info -->
	<div class="contact-imfo-box">
		<div class="container">
			<div class="row">
				<div class="col-md-4">
					<i class="fa fa-volume-control-phone"></i>
					<div class="overflow-hidden">
						<h4>Phone</h4>
						<p class="lead">
							+013 343-3986
						</p>
					</div>
				</div>
				<div class="col-md-4">
					<i class="fa fa-envelope"></i>
					<div class="overflow-hidden">
						<h4>Email</h4>
						<p class="lead">
							gustocraft@gmail.com
						</p>
					</div>
				</div>
				<div class="col-md-4">
					<i class="fa fa-map-marker"></i>
					<div class="overflow-hidden">
						<h4>Location</h4>
						<p class="lead">
							71800, Nilai, Negeri Sembilan
						</p>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- End Contact info -->
	
	<!-- Start Footer -->
	<footer class="footer-area bg-f">
		<div class="container">
			<div class="row">
				<div class="col-lg-3 col-md-6">
					<h3>About Us</h3>
					<p>GustoCraft is a website that can assist you to fill your growling stomache.</p>
				</div>
				<div class="col-lg-3 col-md-6">
					<h3>Contact information</h3>
					<p class="lead">USIM, 71800, Nilai, Negeri Sembilan</p>
					<p class="lead"><a href="#">+03 3008 8131</a></p>
					<p><a href="#"> gustocraft@admin.com</a></p>
				</div>
				<div class="col-lg-3 col-md-6">
    			<h3>SOCIAL MEDIA</h3>
 	  			<ul class="list-inline f-social">
       				<li class="list-inline-item"><a href="https://www.facebook.com/" target="_blank"><i class="fa fa-facebook" aria-hidden="true"></i></a></li>
       				<li class="list-inline-item"><a href="https://www.twitter.com/" target="_blank"><i class="fa fa-twitter" aria-hidden="true"></i></a></li>
       				<li class="list-inline-item"><a href="https://www.linkedin.com/" target="_blank"><i class="fa fa-linkedin" aria-hidden="true"></i></a></li>
       				<li class="list-inline-item"><a href="https://plus.google.com/" target="_blank"><i class="fa fa-google-plus" aria-hidden="true"></i></a></li>
       				<li class="list-inline-item"><a href="https://www.instagram.com/" target="_blank"><i class="fa fa-instagram" aria-hidden="true"></i></a></li>
   			</ul>
			</div>
			</div>
		</div>
		
		<div class="copyright">
			<div class="container">
				<div class="row">
					<div class="col-lg-12">
						<p class="company-name">All Rights Reserved. &copy; 2025 <a href="#">GustoCraft</a> Design By : 
					<a href="http://localhost:8080/Gustocraft/about.jsp">GustoCraft Team</a></p>
					</div>
				</div>
			</div>
		</div>
		
	</footer>
	<!-- End Footer -->
	
	<a href="#" id="back-to-top" title="Back to top" style="display: none;">&uarr;</a>
	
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
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>