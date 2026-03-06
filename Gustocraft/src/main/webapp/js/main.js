document.addEventListener("DOMContentLoaded", () => {
	
		const termsModal = document.getElementById("terms-modal");
	    const termsLink = document.querySelector(".term-service");
	    const closeModal = document.querySelector(".close-button");
 
	    // Show the modal when the terms link is clicked
	    termsLink.addEventListener("click", (event) => {
	    event.preventDefault(); // Prevent default link behavior
	    termsModal.style.display = "block";
	    });

	    // Close the modal when the close button is clicked
	    closeModal.addEventListener("click", () => {
	    termsModal.style.display = "none";
	    });

	    // Close the modal when clicking outside of the modal content
	    window.addEventListener("click", (event) => {
	    if (event.target === termsModal) {
	    termsModal.style.display = "none";
	       }
	   });
});