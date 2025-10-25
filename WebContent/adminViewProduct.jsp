<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*, com.shashi.beans.*, java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Admin - Manage Products</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
    href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<style>
/* Make all cards the same size */
.thumbnail {
    height: 100%;
    min-height: 350px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.thumbnail:hover {
    transform: translateY(-10px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
}

/* Keep images centered */
.thumbnail img {
    margin: auto;
    max-height: 150px;
    max-width: 180px;
}

/* Product info with fixed height */
.productinfo {
    min-height: 50px;
    max-height: 50px;
    overflow: hidden;
    text-overflow: ellipsis;
}

/* Price formatting */
.price {
    font-weight: bold;
    margin: 10px 0;
}

/* Button animations */
.btn {
    transition: transform 0.2s ease, background-color 0.3s ease;
}
.btn:hover {
    transform: scale(1.05);
}
</style>
</head>

<body style="background-color: #B2D1ED;">

<%
/* Checking the admin credentials */
String userName = (String) session.getAttribute("username");
String password = (String) session.getAttribute("password");
String userType = (String) session.getAttribute("usertype");

if (userType == null || !userType.equals("admin") || userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
}

ProductServiceImpl prodDao = new ProductServiceImpl();
List<ProductBean> products = new ArrayList<ProductBean>();

String search = request.getParameter("search");
String type = request.getParameter("type");
String message = "All Products";

if (search != null) {
    products = prodDao.searchAllProducts(search);
    message = "Showing Results for '" + search + "'";
} else if (type != null) {
    products = prodDao.getAllProductsByType(type);
    message = "Showing Results for '" + type + "'";
} else {
    products = prodDao.getAllProducts();
}

if (products.isEmpty()) {
    message = "No items found for the search '" + (search != null ? search : type) + "'";
    products = prodDao.getAllProducts();
}
%>

<jsp:include page="header.jsp" />

<div class="text-center"
    style="color: black; font-size: 16px; font-weight: bold; margin: 20px 0;">
    <%= message %>
</div>

<div class="container">
  <div class="row text-center">
    <%
    for (ProductBean product : products) {
    %>
      <div class="col-sm-4" style="margin-bottom: 20px;">
        <div class="thumbnail">
          <img src="./ShowImage?pid=<%=product.getProdId()%>" alt="Product">
          <p class="productname"><%=product.getProdName()%> (<%=product.getProdId()%>)</p>

          <%
          String description = product.getProdInfo();
          description = description.substring(0, Math.min(description.length(), 100));
          %>
          <p class="productinfo"><%=description%>..</p>

          <p class="price">Rs <%=product.getProdPrice()%></p>

          <form method="post">
              <button type="submit"
                formaction="./RemoveProductSrv?prodid=<%=product.getProdId()%>"
                class="btn btn-danger">Remove Product</button>

              <button type="submit"
                formaction="updateProduct.jsp?prodid=<%=product.getProdId()%>"
                class="btn btn-primary">Update Product</button>
          </form>
        </div>
      </div>
    <%
    }
    %>
  </div>
</div>

<%@ include file="footer.html"%>

</body>
</html>
