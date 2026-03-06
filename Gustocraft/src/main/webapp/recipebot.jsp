<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Recipe Bot</title>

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
    <!-- Icon CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400&display=swap" rel="stylesheet">

    <!-- Chatbot CSS -->
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
        }
        .chat-container {
            width: 100%;
            max-width: 600px;
            height: 600px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            overflow: hidden;
            margin: 20px auto;
        }
        .chat-header {
            background-color: #0078d7;
            color: white;
            padding: 15px;
            text-align: center;
            font-size: 18px;
            font-weight: bold;
        }
        .chat-body {
            flex-grow: 1;
            padding: 15px;
            overflow-y: auto;
            background-color: #f9f9f9;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .chat-message {
            display: inline-block;
            padding: 10px 15px;
            border-radius: 20px;
            max-width: 70%;
            word-wrap: break-word;
        }
        .chat-message.user {
            background-color: #0078d7;
            color: white;
            align-self: flex-end;
        }
        .chat-message.assistant {
            background-color: #e1e1e1;
            color: black;
            align-self: flex-start;
        }
        .chat-footer {
            padding: 15px;
            background-color: #fff;
            border-top: 1px solid #ddd;
            display: flex;
            gap: 10px;
        }
        .chat-footer input[type="text"] {
            flex-grow: 1;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 20px;
            font-size: 14px;
        }
        .chat-footer button {
            background-color: #0078d7;
            color: white;
            border: none;
            border-radius: 20px;
            padding: 10px 15px;
            font-size: 14px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .chat-footer button:hover {
            background-color: #005bb5;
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
                        <li class="nav-item"><a class="nav-link" href="recipes.jsp">Recipes</a></li>
                        <li class="nav-item active"><a class="nav-link" href="recipebot.jsp">Recipe Bot</a></li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" id="dropdown-a" data-toggle="dropdown">Blog</a>
                            <div class="dropdown-menu" aria-labelledby="dropdown-a">
                                <a class="dropdown-item" href="blog-details.jsp">Blog Recipes</a>
                                <a class="dropdown-item" href="blog.jsp">My Blog</a>
                            </div>
                        </li>
                        <li class="nav-item"><a class="nav-link" href="about.jsp">About Us</a></li>
                        <li class="nav-item"><a class="nav-link" href="logout.jsp">Log out</a></li>
                    </ul>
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

    <!-- Start All Pages -->
    <div class="all-page-title page-breadcrumb">
        <div class="container text-center">
            <div class="row">
                <div class="col-lg-12">
                    <h1>Recipe Bot</h1>
                </div>
            </div>
        </div>
    </div>
    <!-- End All Pages -->

    <!-- Start Stuff -->
    <div class="stuff-box">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="heading-title text-center">
                        <h2>Recipe Bot</h2>
                        <p>Find Your Recipe With The AI-ChatBot</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- End Stuff -->

    <!-- Chatbot Section -->
    <div class="chat-container">
        <div class="chat-header">Recipe Bot</div>
        <div class="chat-body" id="chatMessages"></div>
        <div class="chat-footer">
            <input type="text" id="userInput" placeholder="Type your message here...">
            <button id="sendButton">Send</button>
        </div>
    </div>

    <!-- Start Footer -->
	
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


    <!-- ALL PLUGINS -->
	<script src="js/jquery.superslides.min.js"></script>
	<script src="js/images-loded.min.js"></script>
	<script src="js/isotope.min.js"></script>
	<script src="js/baguetteBox.min.js"></script>
	<script src="js/form-validator.min.js"></script>
    <script src="js/contact-form-script.js"></script>
    <script src="js/custom.js"></script>
    <!-- ALL JS FILES -->
    <script src="js/jquery-3.2.1.min.js"></script>
    <script src="js/popper.min.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <!-- Chatbot JavaScript -->
    <script>
        async function sendMessage() {
            const userInputElement = document.getElementById("userInput");
            const userInput = userInputElement.value.trim();
            const chatMessages = document.getElementById("chatMessages");

            if (!userInput) {
                alert("Please enter a message.");
                return;
            }

            const userMessage = document.createElement("div");
            userMessage.className = "chat-message user";
            userMessage.innerText = userInput;
            chatMessages.appendChild(userMessage);

            userInputElement.value = "";

            const assistantMessage = document.createElement("div");
            assistantMessage.className = "chat-message assistant";
            assistantMessage.innerText = "Thinking...";
            chatMessages.appendChild(assistantMessage);

            chatMessages.scrollTop = chatMessages.scrollHeight;

            try {
                const response = await fetch("http://127.0.0.1:5000/generate", {
                    method: "POST",
                    headers: { "Content-Type": "application/json" },
                    body: JSON.stringify({ input_text: userInput }),
                });

                if (!response.ok) {
                    throw new Error(`HTTP error! Status: ${response.status}`);
                }

                const data = await response.json();
                assistantMessage.innerText = data.response;
            } catch (error) {
                console.error("Error:", error);
                assistantMessage.innerText = "Error: Unable to process your request.";
            }

            chatMessages.scrollTop = chatMessages.scrollHeight;
        }

        document.getElementById("sendButton").addEventListener("click", sendMessage);
        document.getElementById("userInput").addEventListener("keypress", function (e) {
            if (e.key === "Enter") {
                sendMessage();
            }
        });
    </script>
</body>
</html>