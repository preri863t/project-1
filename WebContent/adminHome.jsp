<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*, com.shashi.beans.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Admin Home</title>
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
.tab button {
    width: 220px;
    margin: 10px 0;
    padding: 12px;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    transition: transform 0.2s ease, box-shadow 0.3s ease;
}
.tab button:hover {
    transform: scale(1.05);
    box-shadow: 0 6px 15px rgba(0,0,0,0.3);
}
</style>
</head>

<body>
<%
/* Checking the user credentials */
String userType = (String) session.getAttribute("usertype");
String userName = (String) session.getAttribute("username");
String password = (String) session.getAttribute("password");

if (userType == null || !userType.equals("admin")) {
    response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
} else if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
}
%>

<jsp:include page="header.jsp" />

<div class="container text-center" style="margin-top: 40px;">
    <h2 style="font-weight: bold; margin-bottom: 30px;">Admin Dashboard</h2>

    <div class="tab">
        <form>
            <button type="submit" formaction="adminViewProduct.jsp" class="btn btn-primary btn-lg btn-block">
                View Products
            </button>
            <button type="submit" formaction="addProduct.jsp" class="btn btn-success btn-lg btn-block">
                Add Products
            </button>
            <button type="submit" formaction="removeProduct.jsp" class="btn btn-danger btn-lg btn-block">
                Remove Products
            </button>
            <button type="submit" formaction="updateProductById.jsp" class="btn btn-warning btn-lg btn-block">
                Update Products
            </button>
        </form>
    </div>
</div>

<%@ include file="footer.html"%>
</body>
</html>
