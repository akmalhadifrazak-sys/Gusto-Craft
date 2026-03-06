<!DOCTYPE html>
<html lang="en"><!-- Basic -->
<head>
	<meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">   
   
    <!-- Mobile Metas -->
    <meta name="viewport" content="width=device-width, initial-scale=1">
 
     <!-- Site Metas -->
    <title>GustoCraft Home</title>  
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

    <!--[if lt IE 9]>
      <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
      <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
    <![endif]-->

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
						<li class="nav-item active"><a class="nav-link" href="mainpage.jsp">Home</a></li>
						<li class="nav-item"><a class="nav-link" href="recipes.jsp">Recipes</a></li>
						<li class="nav-item"><a class="nav-link" href="recipebot.jsp">Recipe Bot</a></li>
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
	
	<!-- Start slides -->
	<div id="slides" class="cover-slides">
		<ul class="slides-container">
			<li class="text-center">
				<img src="images/slider-01.jpg" alt="">
				<div class="container">
					<div class="row">
						<div class="col-md-12">
							<h1 class="m-b-20"><strong>Welcome To <br> GustoCraft</strong></h1>
							<p class="m-b-40">Turn Ingredients Into Inspiration! <br> 
							Emphasizes creativity and turning simple inputs into exciting recipes.</p>
							<p><a class="btn btn-lg btn-circle btn-outline-new-white" href="recipes.jsp">Find Your Recipes</a></p>
						</div>
					</div>
				</div>
			</li>
			<li class="text-center">
				<img src="images/slider-02.jpg" alt="">
				<div class="container">
					<div class="row">
						<div class="col-md-12">
							<h1 class="m-b-20"><strong>Welcome To <br> GustoCraft</strong></h1>
							<p class="m-b-40">From Pantry to Plate in Seconds! <br> 
							Highlights speed and convenience in generating recipes.</p>
							<p><a class="btn btn-lg btn-circle btn-outline-new-white" href="recipes.jsp">Find Your Recipes</a></p>
						</div>
					</div>
				</div>
			</li>
			<li class="text-center">
				<img src="images/slider-03.jpg" alt="">
				<div class="container">
					<div class="row">
						<div class="col-md-12">
							<h1 class="m-b-20"><strong>Welcome To <br> GustoCraft</strong></h1>
							<p class="m-b-40">No Waste, Just Taste!  <br> 
							Focuses on reducing food waste while creating delicious meals.</p>
							<p><a class="btn btn-lg btn-circle btn-outline-new-white" href="recipes.jsp">Find Your Recipes</a></p>
						</div>
					</div>
				</div>
			</li>
		</ul>
		<div class="slides-navigation">
			<a href="#" class="next"><i class="fa fa-angle-right" aria-hidden="true"></i></a>
			<a href="#" class="prev"><i class="fa fa-angle-left" aria-hidden="true"></i></a>
		</div>
	</div>
	<!-- End slides -->
	
	<!-- Start About -->
	<div class="about-section-box">
		<div class="container">
			<div class="row">
				<div class="col-lg-6 col-md-6 col-sm-12">
					<img src="images/about-img.jpg" alt="" class="img-fluid">
				</div>
				<div class="col-lg-6 col-md-6 col-sm-12 text-center">
					<div class="inner-column">
						<h1>Welcome To <span>GustoCraft</span></h1>
						<h4>Little Story</h4>
						<p>Alex, a passionate cook, often struggled to figure out what to make with leftover ingredients. Frustrated by food waste and endless recipe searches, Alex created GustoCraft,a web app that turns random ingredients into delicious recipes instantly. </p>
						<p>GustoCraft quickly became a go to tool for families, students, and food lovers worldwide, transforming cooking into a joyful, waste free adventure. With every dish, it proved that even the simplest ingredients could become something extraordinary.</p>
						<a class="btn btn-lg btn-circle btn-outline-new-white" href="recipes.jsp">Find Your Recipes</a>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- End About -->
	
	<!-- Start QT -->
	<div class="qt-box qt-background">
		<div class="container">
			<div class="row">
				<div class="col-md-8 ml-auto mr-auto text-left">
					<p class="lead ">
						" A great dish starts with what you have, not what you don't. Trust your pantry, and let creativity do the rest. "
					</p>
					<span class="lead">Michael Strahan</span>
				</div>
			</div>
		</div>
	</div>
	<!-- End QT -->
	
		<!-- Start Menu -->
	<div class="menu-box">
		<div class="container">
			<div class="row">
				<div class="col-lg-12">
					<div class="heading-title text-center">
						<h2>Recommended Recipes</h2>
						<p>Discover recipes that delight your taste buds</p>
					</div>
				</div>
			</div>
			<div class="row special-list">
				<div class="col-lg-4 col-md-6 special-grid">
					<div class="gallery-single fix" data-toggle="modal" data-target="#recipeModal1">
						<img src="images/15minuteburger.jpg" class="img-fluid" alt="Recipe 1">
						<div class="why-text">
							<h4>15-minute chicken & halloumi burgers</h4>
						</div>
					</div>
				</div>

				<div class="col-lg-4 col-md-6 special-grid">
					<div class="gallery-single fix" data-toggle="modal" data-target="#recipeModal2">
						<img src="images/lambpilaf.jpg" class="img-fluid" alt="Recipe 2">
						<div class="why-text">
							<h4>Lamb Pilaf (Plov)</h4>
						</div>
					</div>
				</div>

				<div class="col-lg-4 col-md-6 special-grid">
					<div class="gallery-single fix" data-toggle="modal" data-target="#recipeModal3">
						<img src="images/strawberries.jpg" class="img-fluid" alt="Recipe 3">
						<div class="why-text">
							<h4>Strawberries Romanoff</h4>
						</div>
					</div>
				</div>

				<div class="col-lg-4 col-md-6 special-grid">
					<div class="gallery-single fix" data-toggle="modal" data-target="#recipeModal4">
						<img src="images/potatosalad.jpg" class="img-fluid" alt="Recipe 4">
						<div class="why-text">
							<h4>Potato Salad (Olivier Salad)</h4>
						</div>
					</div>
				</div>

				<div class="col-lg-4 col-md-6 special-grid">
					<div class="gallery-single fix" data-toggle="modal" data-target="#recipeModal5">
						<img src="images/blinipancakes.jpg" class="img-fluid" alt="Recipe 5">
						<div class="why-text">
							<h4>Blini Pancakes</h4>
						</div>
					</div>
				</div>

				<div class="col-lg-4 col-md-6 special-grid">
					<div class="gallery-single fix" data-toggle="modal" data-target="#recipeModal6">
						<img src="images/fishsoup.jpg" class="img-fluid" alt="Recipe 6">
						<div class="why-text">
							<h4>Fish Soup ()</h4>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

    <!-- Recipe 1 Modal -->
    <div class="modal fade" id="recipeModal1" tabindex="-1" aria-labelledby="recipeModal1Label" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="recipeModal1Label">15-minute chicken & halloumi burgers</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <p><strong>Ingredients:</strong></p>
                    <p>2 Chicken Breasts, 1/2 Lemon Juice, 1/4 Cabbage, 1 tbsp Oil, 2 Buns, 2 tbsp Mayonnaise, 4 tbsp Hotsauce, 250g Cheese, 4 leaves Lettuce, 4 tbsp Sour Cream</p>
                    <p><strong>Instructions:</strong></p>
                    <p>STEP 1: Put the chicken breasts between two pieces of baking parchment and use a rolling pin to gently bash them until they are approximately 1cm thick. Cut each chicken breast into two even pieces.</p>
                    <p>STEP 2: If you're using a frying pan, heat two frying pans over medium-high heat, with one of them containing oil. Fry the chicken in the oiled pan for 3-4 mins on each side until they are cooked through. Season the chicken, reduce the heat, drizzle in the chilli sauce and half of the lemon juice, and cook for an additional 1-2 mins until the sauce is reduced. Remove the chicken from the heat.</p>
                    <p>STEP 3: If you're using an air fryer, preheat it to 180C for 4 mins. Add the chicken to the air fryer and cook for 12 mins. Drizzle over the chilli sauce and half the lemon juice and cook for an additional 1-2 mins until the chicken is cooked through and the sauce is reduced. Remove the chicken and keep it warm.</p>
                    <p>STEP 4: While the chicken is cooking, toast the buns in the dry frying pan for 30 seconds. Transfer them to a plate. If you're using an air fryer, put the buns in the air fryer for 1-2 mins until they are warm. Increase the air fryer temperature to 200C. Add the halloumi to the air fryer basket and cook for 10 mins, turning halfway through, until it's golden. Toss the cabbage with the mayo and the remaining lemon juice.</p>
                    <p>STEP 5: Spoon the hummus (or dip of your choice) into the toasted buns, then top with the rocket, chilli chicken, halloumi, and peppers. Drizzle with a little more chilli sauce, spoon over the cabbage, season with black pepper, and top with the bun lids. Serve with any extra cabbage on the side or a green salad.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Recipe 2 Modal -->
    <div class="modal fade" id="recipeModal2" tabindex="-1" aria-labelledby="recipeModal2Label" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="recipeModal2Label">Lamb Pilaf (Plov)</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                   </div>
                <div class="modal-body">
                    <p><strong>Ingredients:</strong></p>
                    <p>50g Lamb, 2 tbs Butter, 2 cloves Garlic, 120g Prunes, 1 chopped Onion, 600ml Vegetable Stock, 1 tbs Lemon Juice, 450g Lamb, 2 cups Rice, Pinch Saffron, Garnish Parsley</p>
                    <p><strong>Instructions:</strong></p>
                    <p>STEP 1: Place the raisins and prunes into a small bowl and pour over enough water to cover. Add lemon juice and let soak for at least 1 hour. Drain. Roughly chop the prunes.</p>
                    <p>STEP 2: Meanwhile, heat the butter in a large pan, add the onion, and cook for 5 minutes. Add cubed lamb, ground lamb, and crushed garlic cloves. Fry for 5 minutes, stirring constantly until browned. Pour 2/3 cup (150 milliliters) of stock into the pan. Bring to a boil, then lower the heat, cover, and simmer for 1 hour, or until the lamb is tender.</p>
                    <p>STEP 3: Add the remaining stock and bring to a boil. Add rinsed long-grain white rice and a large pinch of saffron. Stir, then cover, and simmer for 15 minutes, or until the rice is tender. Add the drained raisins, drained chopped prunes, and salt and pepper to taste. Heat through for a few minutes, then turn out onto a warmed serving dish and garnish with sprigs of flat-leaf parsley.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Recipe 3 Modal -->
    <div class="modal fade" id="recipeModal3" tabindex="-1" aria-labelledby="recipeModal3Label" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="recipeModal3Label">Strawberries Romanoff</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                   </div>
                <div class="modal-body">
                    <p><strong>Ingredients:</strong></p>
                    <p>4 tbs Grand Marnier, 2 pint Strawberries, 1 cup Cream, 4 tbs Sugar, 1/4 cup Sour Cream</p>
                    <p><strong>Instructions:</strong></p>
                    <p>STEP 1: In a medium bowl, combine hulled and quartered strawberries, 4 Tbsp sugar and 4 Tbsp liqueur, stir to combine then cover and refrigerate at least 1 hour and up to 2 hours, stirring once or twice.</p>
                    <p>STEP 2: Just before serving, in a large mixing bowl, combine 1 cup cold heavy cream and 1/4 cup powdered sugar, and beat with an electric mixer until stiff peaks form. Using a spatula, fold in 1/4 cup sour cream just until well blended. To serve, stir strawberries then divide between 6 serving glasses or bowls. Spoon cream over strawberries, dividing evenly. Serve right away or chill and enjoy within 2 hours of assembly.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Recipe 4 Modal -->
    <div class="modal fade" id="recipeModal4" tabindex="-1" aria-labelledby="recipeModal4Label" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="recipeModal4Label">Potato Salad (Olivier Salad)</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                   </div>
                <div class="modal-body">
                    <p><strong>Ingredients:</strong></p>
                    <p>4 Potatoes, 1/2 tbs White Wine Vinegar, 4 oz Dill, 3 Carrots, 4 Eggs, 1 can Peas, 1 tbs Salt, 7 oz Sausages, 4 onions, 1 cup Mayonnaise</p>
                    <p><strong>Instructions:</strong></p>
                    <p>STEP 1: Cut the potatoes and carrots into small uniform cubes. Place them in a large pot and fill with water. Add salt and vinegar. Bring it to a boil over medium high heat, and then reduce the heat to medium and continue to cook until the potatoes are cooked through, about 15 minutes. Drain the potatoes and let it cool to room temperature.</p>
                    <p>STEP 2: Meanwhile, cut the sausage and pickles into small cubes, and chop the green onions. Cut the hard-boiled eggs into small cubes as well. If using fresh dill, chop them as well. In a large bowl, combine potatoes, carrots, sausage, pickles, peas and green onions. Add mayo and dill and mix until well combined. Salt and pepper to taste. Cover with a plastic wrap and refrigerate for at least 1 hour before serving.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Recipe 5 Modal -->
    <div class="modal fade" id="recipeModal5" tabindex="-1" aria-labelledby="recipeModal5Label" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="recipeModal5Label">Blini Pancakes</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                   </div>
                <div class="modal-body">
                    <p><strong>Ingredients:</strong></p>
                    <p>1/2 cup Buckwheat, 1 tsp Yeast, 1 Separated Egg, 2/3 Cup Flour, 1 cup Milk, 1/2 tsp Salt, 2 tbs Butter</p>
                    <p><strong>Instructions:</strong></p>
                    <p>STEP 1: In a large bowl, whisk together 1/2 cup buckwheat flour, 2/3 cup all-purpose flour, 1/2 teaspoon salt, and 1 teaspoon yeast. Make a well in the center and pour in 1 cup warm milk, whisking until the batter is smooth. Cover the bowl and let the batter rise until doubled, about 1 hour.</p>
                    <p>STEP 2: Enrich and Rest the Batter: Stir 2 tablespoons melted butter and 1 egg yolk into the batter. In a separate bowl, whisk 1 egg white until stiff, but not dry. Fold the whisked egg white into the batter. Cover the bowl and let the batter stand 20 minutes.</p>
                    <p>STEP 3: Pan-Fry the Blini: Heat butter in a large nonstick skillet over medium heat. Drop quarter-sized dollops of batter into the pan, being careful not to overcrowd the pan. Cook for about 1 minute or until bubbles form. Turn and cook for about 30 additional seconds. Remove the finished blini onto a plate and cover them with a clean kitchen towel to keep warm. Add more butter to the pan and repeat the frying process with the remaining batter.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Recipe 6 Modal -->
    <div class="modal fade" id="recipeModal6" tabindex="-1" aria-labelledby="recipeModal6Label" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="recipeModal6Label">Fish Soup (Ukha)</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                   </div>
                <div class="modal-body">
                    <p><strong>Ingredients:</strong></p>
                    <p>2 tbs Olive Oil, 3 cups Fish Stock, 3 Bay Leaf, 1 sliced Onion, 2 medium Carrots, 3 cups Water, 4 large Potatoes, 1 Cod, 1 Salmon</p>
                    <p><strong>Instructions:</strong></p>
                    <p>STEP 1: In a medium pot, heat the olive oil over medium-high heat.Add the onions and cook, stirring occasionally until the onions start to caramelize.Add the carrots and cook until the carrots start to soften, about 4 more minutes.Add the stock, water, potatoes, bay leaves, and black peppercorns.</p>
                    <p>STEP 2: Season with salt and bring to a boil.Reduce heat, cover and cook for 10 minutes.Add the millet and cook for 15 more minutes until millet and potatoes are cooked.Gently add the fish cubes.Stir and bring the soup to a simmer.</p>
                    <p>STEP 3: The fish will cook through very fast, so make sure to not overcook them.They are done when the flesh is opaque and flakes easily.Garnish the soup with chopped fresh dill or parsley before serving.</p>
				</div>
            </div>
        </div>
    </div>

	<!-- Repeat modals for other recipes as needed -->
	
	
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
</body>
</html>