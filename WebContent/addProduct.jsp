<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*, com.shashi.beans.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Admin - View Products</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap -->
<link rel="stylesheet"
    href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<style>
body {
    background-color: #B2D1ED;
}
.card {
    border-radius: 12px;
    margin: 15px;
    background: #fff;
    box-shadow: 0 2px 6px rgba(0,0,0,0.2);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    padding: 15px;
    height: 100%;
}
.card:hover {
    transform: translateY(-6px);
    box-shadow: 0 8px 18px rgba(0,0,0,0.25);
}
.card img {
    max-height: 150px;
    object-fit: contain;
    margin: 0 auto 10px auto;
}
.product-name {
    font-size: 16px;
    font-weight: bold;
    margin-bottom: 5px;
}
.product-info {
    font-size: 13px;
    color: #555;
    min-height: 40px;
    margin-bottom: 10px;
}
.price {
    font-size: 18px;
    font-weight: bold;
    color: #27ae60;
    margin-bottom: 15px;
}
.btn-block {
    margin-top: 8px;
}
</style>
</head>
<body>

<%
/* Checking the user credentials */
String userName = (String) session.getAttribute("username");
String password = (String) session.getAttribute("password");
String userType = (String) session.getAttribute("usertype");

if (userType == null || !userType.equals("admin")) {
    response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
} else if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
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

<div class="container" style="margin-top: 30px; margin-bottom: 40px;">
    <h3 class="text-center" style="font-weight: bold; margin-bottom: 25px; color: #000;">
        <%= message %>
    </h3>

    <div class="row">
        <%
        for (ProductBean product : products) {
        %>
        <div class="col-sm-4">
            <div class="card text-center">
                <img src="./ShowImage?pid=<%=product.getProdId()%>" alt="Product" class="img-responsive">
                <p class="product-name">
                    <%=product.getProdName()%> (<%=product.getProdId()%>)
                </p>
                <p class="product-info"><%=product.getProdInfo()%></p>
                <p class="price">Rs <%=product.getProdPrice()%></p>

                <form method="post">
                    <button type="submit"
                        formaction="./RemoveProductSrv?prodid=<%=product.getProdId()%>"
                        class="btn btn-danger btn-block">
                        Remove Product
                    </button>
                    <button type="submit"
                        formaction="updateProduct.jsp?prodid=<%=product.getProdId()%>"
                        class="btn btn-primary btn-block">
                        Update Product
                    </button>
                </form>
            </div>
        </div>
        <%
        }
        %>
    </div>
</div>

<%@ include file="footer.html" %>

</body>
</html>
