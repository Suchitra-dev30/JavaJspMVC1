<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Index Page</title>
<style>
	.header{
		display: flex;
		justify-content: center;
		align-content: center;
		border-spacing: 2px;
		border: 1px solid black;
		background-color: #00f;
	
	}
	.header h1{
		color: white;
	}
	.main{
		display: flex;
		justify-content: center;
		align-items:center;
		border: 1px dashed red;
		height: 10%;
		
	}
	.main #signup{
		color: #fff;
		background-color:#000;
		border: 1px solid black;
	}
	.main #signin{
		color: #fff;
		background-color:#00f;
		border: 1px solid white;
	}
	.main #signup a{
		color: white;
		text-decoration: none;
}
	.main #signin a{
		color: white;
		text-decoration: none;
}
</style>
</head>
<body>
	<div class="header">
		<h1>Welcome to Index Page</h1>
	</div>
	
	<div class="main">
		<button type="button" id="signup"><a href="Register.jsp">Sign Up</a></button>
		<button type="button"id="signin"><a href="Login.jsp">Sign In</a></button>
	</div>
	
</body>
</html>