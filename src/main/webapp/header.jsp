<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>header</title>
<link href="https://cdn.jsdelivr.net/npm/daisyui@5" rel="stylesheet" type="text/css" />
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
</head>

<body>
	<nav class="navbar navbar-light bg-light shadow-sm shadow-custom p-3" ">
	  <div class="container-fluid">
	  <a href="home.jsp" class="navbar-brand">Cashify</a>
	    
	    
	    <!-- Search Form -->
	    <form class="d-flex me-3  w-92">
	      <input class="form-control bg-gray me-2" type="search" 
	        placeholder="Search for mobiles, accessories & More" 
	        aria-label="Search" style="max-width: 500px; width: 100%;">
	    </form>

	    <!-- Location Dropdown -->
	    <div class="dropdown me-9">
	      <button class="btn btn-outline-primary dropdown-toggle" type="button" id="locationDropdown" data-bs-toggle="dropdown" aria-expanded="false">
	        Select Location
	      </button>
	      <ul class="dropdown-menu" aria-labelledby="locationDropdown">
	        <li><a class="dropdown-item" href="#">New Delhi</a></li>
	        <li><a class="dropdown-item" href="#">Mumbai</a></li>
	        <li><a class="dropdown-item" href="#">Bangalore</a></li>
	        <li><a class="dropdown-item" href="#">Hyderabad</a></li>
	        <li><a class="dropdown-item" href="#">Chennai</a></li>
	      </ul>
	    </div>
			
	    <!-- Login Button -->
	    <div class"flex">
	    <a href="registration.jsp"><button class="btn btn-outline-success w-28" type="submit" >Registration</button></a>
	    <a href="login.jsp"><button class="btn btn-outline-success w-24" type="submit" >Login</button></a>
	    </div>
	  </div>
	</nav>
	
</body>

<script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
</html>
