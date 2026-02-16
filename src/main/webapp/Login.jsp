<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<style>
	.header{
		display: flex;
		justify-content: center;
		align-items: center;
		border: 1px solid black;
		background-color: black;
	}
	.header h2{
		color: #fff;
	}
	body {
		background-image: url('./images/loginpage.jpg');
		background-repeat: no-repeat;
		background-size: cover;
}
	form {
	
		background-color: #fff;
		border: 1px solid black;
		width: 200px;
		border-radius: 10px;
		align-content: center;
}
	.login-form{
		display: flex;
		justify-content: flex-end;
		align-content: flex-end;
		 
	}
</style>
</head>
<body>
	<div class="header">
	<h2>Welcome to Sign In page</h2>
	</div>
	<br><br>
	<div class="login-form">
	<form action="LoginAction.jsp" method="post">
		<table>
		<tr> <td style="text-align: center;"><input type="number" name="uid" placeholder="Enter User Id"> </td> </tr>
		<tr> <td style="text-align: center;"><input type="password" name="pa" placeholder="Enter Password"></td> </tr>
		<tr> <td style="text-align: center;"><input type="submit" value="Sign In"></td> </tr>
		</table>
		
		<% String msg=request.getParameter("msg");
		if("valid".equals(msg)){
		%><h3 style="color: green;">Login has done Successfully</h3>
		<%} 
		if("invalid".equals(msg)){
		%><h3 style="color: purple;">Invalid UserId / Password</h3>
		<%}
		if("error".equals(msg)){
		%><h3 style="color: purple;">Something went wrong</h3>
		<%} 
		if("logout".equals(msg)){
		%><h3 style="color: green;">Successfully Logged out</h3>
		<%}
		if("update".equals(msg)){
		%><h3 style="color: green;">Profile Updated Successfully</h3>
		<%}
		if("noupdate".equals(msg)){
		%><h3 style="color: green;">Profile NOT Updated</h3>
		<%} %>
	</form>
		
		
	</div>
</body>
</html>