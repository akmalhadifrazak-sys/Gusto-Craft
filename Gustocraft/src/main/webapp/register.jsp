<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Sign Up</title>
    <!-- Font Icon -->
    <link rel="stylesheet" href="fonts/material-icon/css/material-design-iconic-font.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&family=Pacifico&display=swap" rel="stylesheet">
    <!-- Main css -->
    <link rel="stylesheet" href="css/style-login.css">
    <style>
        /* Inline styles from previous implementation */
        .welcome-container {
            text-align: center;
             margin-bottom: 40px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .welcome-header {
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .welcome-header img {
            width: 80px;
            height: auto;
            margin-right: 15px;
        }
        .welcome-header h1 {
            font-family: 'Pacifico', cursive;
            font-size: 3rem;
            color: #FF5722;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
            margin: 0;
        }
        .welcome-container p {
            font-family: 'Poppins', sans-serif;
            font-size: 1.2rem;
            color: #555;
            margin-top: 10px;
        }
        .welcome-container .highlight {
            color: #FF5722;
            font-weight: 600;
        }
        body {
        	background-image: url('images/bgsignup(4).jpg'); /* Replace with your image path */
        	background-size: cover; /* Ensures the image covers the entire screen */
        	background-position: center; /* Centers the image */
        	background-attachment: fixed; /* Keeps the background fixed when scrolling */
        	font-family: 'Poppins', sans-serif;
    	}
        .error-message {
            color: red;
            font-size: 0.9em;
            font-weight: bold;
            margin-top: -10px;
            margin-bottom: 10px;
        }
        
        /* Modal styles */
        .modal {
    	display: none; /* Hidden by default */
    	position: fixed;
    	z-index: 1000; /* Ensure modal is above other elements */
    	eft: 0;
    	top: 0;
    	width: 100%;
    	height: 100%;
    	overflow: auto;
    	background-color: rgba(0, 0, 0, 0.6); /* Semi-transparent background */
		}
		.modal-content {
    	background-color: #fff;
    	margin: 10% auto;
    	padding: 20px;
    	border-radius: 10px;
    	width: 60%;
    	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
    	z-index: 1010; /* Ensure modal content is on top */
		}
        .close-button {
            float: right;
            font-size: 1.5rem;
            font-weight: bold;
            cursor: pointer;
            color: #FF5722;
        }
        .close-button:hover {
            color: #FF3D00;
            text-decoration: none;
        }
        .signup-image {
    		text-align: center;
    		margin-bottom: 20px; /* Adds space below the video for the link */
		}
        .signup-video {
    		width: 100%; /* Full width */
    		max-height: 400px; /* Restrict video height if needed */
    		object-fit: cover; /* Ensure video scales without distortion */
    		border-radius: 10px; /* Optional: rounded corners */
		}
		.signup-image-link {
    		display: block; /* Ensure the link appears on a new line */
    		margin-top: 10px; /* Space above the link */
    		font-family: 'Poppins', sans-serif; /* Consistent font */
    		font-size: 1rem;
    		color: #555;
    		text-decoration: none;
		}
		.signup-image-link:hover {
    		color: #FF5722; /* Highlight color on hover */
		}
		/* Adjusted styles for CAPTCHA */
    	#captcha-display {
        font-size: 1.5rem;
    	font-family: 'Courier New', monospace;
    	font-weight: bold;
    	background-color: #f9f9f9; /* Light gray background for visibility */
    	border: 1px solid #ccc; /* Border for clarity */
    	padding: 10px; /* Space inside the box */
    	margin-top: 10px; /* Space between label and box */
    	border-radius: 5px; /* Rounded corners */
    	text-align: center; /* Center-align the CAPTCHA text */
    	width: 100%; /* Matches input field width */
    	box-sizing: border-box; /* Ensures proper width calculation */
    	}

    	#captcha {
        margin-top: 10px;
        width: 100%;
        box-sizing: border-box;
    	}
    	.form-group {
        margin-bottom: 20px; /* Add consistent spacing between form groups */
    	}
    	#error-message {
    	color: red;
    	font-weight: bold;
    	margin-top: 10px;
		}
		#success-message {
    	color: green;
    	font-weight: bold;
    	margin-top: 10px;
		}
    </style>
</head>
<body>
    <div class="main">
        <section class="signup">
            <div class="container">
                <div class="welcome-container">
                    <div class="welcome-header">
                        <img src="images/logo(1).png" alt="GustoCraft Logo">
                        <h1>WELCOME TO GUSTOCRAFT</h1>
                    </div>
                    <p>Join the <span class="highlight">adventure of flavors</span> and ignite your culinary creativity!</p>
                </div>
                <div class="signup-content">
                    <div class="signup-form">
                        <h2 class="form-title">Sign up</h2>
                        <form method="POST" class="register-form" id="register-form" action="signup">
                            <div class="form-group">
                                <label for="name"><i class="zmdi zmdi-account material-icons-name"></i></label>
                                <input type="text" name="name" id="name" placeholder="Your Name" aria-label="Name" required />
                            </div>
                            <div class="form-group">
                                <label for="email"><i class="zmdi zmdi-email"></i></label>
                                <input type="email" name="email" id="email" placeholder="Your Email" required />
                            </div>
                            <div class="form-group">
                                <label for="pass"><i class="zmdi zmdi-lock"></i></label>
                                <input type="password" name="pass" id="pass" placeholder="Password" required />
                            </div>
                            <div class="form-group">
                                <label for="re_pass"><i class="zmdi zmdi-lock-outline"></i></label>
                                <input type="password" name="re_pass" id="re_pass" placeholder="Confirm password" required />
                                <small id="password-strength" class="error-message"></small>
                            </div>
                            <div class="form-group">
                                 <label for="captchaInput">Enter the CAPTCHA below:</label>
        						<img src="captcha.jsp" alt="CAPTCHA Image">
        						<input type="text" name="captchaInput" id="captchaInput" placeholder="Type here" required />
    						</div>
                            <div id="error-message" class="error-message">
    						<%= request.getAttribute("errorMessage") != null ? request.getAttribute("errorMessage") : "" %>
							</div>
							<div id="success-message" class="success-message" style="color: green;">
    						<%= request.getAttribute("successMessage") != null ? request.getAttribute("successMessage") : "" %>
							</div>
                            <div class="form-group">
                                <input type="checkbox" name="agree-term" id="agree-term" class="agree-term" required />
                                <label for="agree-term" class="label-agree-term">
                                    <span><span></span></span>I agree to all statements in 
                                    <a href="javascript:void(0)" class="term-service">Terms of service</a>
                                </label>
                            </div>
                            <div class="form-group form-button">
                                <input type="submit" name="signup" id="signup" class="form-submit" value="Register" />
                            </div>
                        </form>
                    </div>
                    <div class="signup-image">
    					<video class="signup-video" autoplay loop muted>
        						<source src="videos/introsignup.mp4" type="video/mp4">
        						</video>
    							<a href="signin.jsp" class="signup-image-link">I am already member</a>
					</div>
                </div>
            </div>
        </section>
    </div>
    <!-- Modal -->
    <div id="terms-modal" class="modal">
        <div class="modal-content">
            <span class="close-button">&times;</span>
            <h2>Terms of Service</h2>
            <p>By registering for GustoCraft, you agree to adhere to our community standards, respect copyright laws, and avoid sharing prohibited content.</p>
            <p>1. Respectful Conduct: Users must engage respectfully and refrain from sharing harmful, offensive, or illegal content.</p>
            <p>2. Content Ownership: Users retain ownership of their uploads but grant GustoCraft a license to display and promote their content.</p>
            <p>3. Copyright Compliance: Only share content that you own or have the rights to use.</p>
            <p>4. Privacy Protection: User data will be used responsibly to enhance the platform experience and will not be sold to third parties.</p>
            <p>5. Account Responsibility: Users are responsible for safeguarding their login credentials and all activities under their accounts.</p>
        </div>
    </div>
    <script src="js/main.js"></script>
</body>
</html>