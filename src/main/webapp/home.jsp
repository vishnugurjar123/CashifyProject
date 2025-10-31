<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
</head>
<body>
<jsp:include page="header.jsp"></jsp:include>

<div id="carouselExampleInterval" class="carousel slide mt-3 h-92" data-bs-ride="carousel">
  <div class="carousel-inner" style="border-radius: 20px">
    <div class="carousel-item active" data-bs-interval="10000">
      <img src="https://s3no.cashify.in/cashify/web/00e7577066424773866aa67096df94c4.webp?p=default&s=lg" class="d-block w-100" alt="...">
    </div>
    <div class="carousel-item" data-bs-interval="2000">
      <img src="https://s3no.cashify.in/cashify/web/0b688d8a87f442e68bf1408c0736b323.webp?p=default&s=lg" class="d-block w-100" alt="...">
    </div>
    <div class="carousel-item"data-bs-interval="3000">
      <img src="https://s3no.cashify.in/cashify/web/753432b9b22448d4950ce1d2f843d2a0.webp?p=default&s=lg">
    </div>
    <div class="carousel-item"data-bs-interval="4000">
      <img src="https://s3no.cashify.in/cashify/web/0b688d8a87f442e68bf1408c0736b323.webp?p=default&s=lg" alt="...">
    </div>
    <div class="carousel-item"data-bs-interval="5000">
      <img src="https://s3no.cashify.in/cashify/web/b00327f2dd534e26925be418cb653406.webp?p=default&s=lg" class="d-block w-100" alt="...">
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleInterval" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleInterval" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>
<!-- end  -->
<div class="container mt-5">
  <h2 class="mb-4">Our Services</h2>

  <div class="d-flex flex-wrap justify-content-center gap-4">
    <!-- Sell Phone -->
        <a href="login.jsp"><button type="button" class="  rounded  text-center p-3">
      <img src="https://s3no.cashify.in/builder/cd13764b153e46e19f9c6551ee52b5e6.webp?p=default&s=lg" 
           alt="icon" width="150" height="150" class="mb-2">
      <p class="mb-0"><strong>Sell Phone</strong></p>
    </button></a>
    
    <!-- Buy Gadgets -->
     <a href="login.jsp"><button type="button" class=" rounded text-center p-3">
      <img src="https://s3no.cashify.in/builder/19025a0f739948159cb2f8d029ba2b0d.webp?p=default&s=lg" 
           alt="icon" width="150" height="150" class="mb-2">
      <p class="mb-0"><strong>Buy Gadgets</strong></p>
    </button></a>

    <!-- Buy Phone -->
     <a href="login.jsp"><button type="button" class="rounded  text-center p-3">
      <img src="https://s3no.cashify.in/builder/caa3a1efa51541a5aa37fd292790ea81.webp?p=default&s=lg" 
           alt="icon" width="150" height="150" class="mb-2">
      <p class="mb-0"><strong>Buy Phone</strong></p>
    </button></a>

    <!-- Buy Laptops -->
    <a href="login.jsp"> <button type="button" class="  rounded text-center p-3">
      <img src="https://s3no.cashify.in/builder/3e1f26febd3f4056a7ac5104a122aa94.webp?p=default&s=lg" 
           alt="icon" width="150" height="150" class="mb-2">
      <p class="mb-0"><strong>Buy Laptops</strong></p>
    </button></a>

    <!-- Repair Phone -->
     <a href="login.jsp"><button type="button" class=" rounded text-center p-3">
      <img src="https://s3no.cashify.in/builder/b35c134330e5422699aed92d1254789d.webp?p=default&s=lg" 
           alt="icon" width="150" height="150" class="mb-2">
      <p class="mb-0"><strong>Repair Phone</strong></p>
    </button></a>
  </div>
</div>


</div>
	<jsp:include page="footer.jsp"></jsp:include>

</body>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
</html>