<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Page</title>
<style>
	body {
	background-image: url('./images/signuppage.jpg');
	background-repeat: no-repeat;
	background-size: cover;
}
	form {
	background-color: white;
	border: 1px solid black;
	width: 250px;
	border-radius: 10px;
	
}
</style>
</head>
<body>
	<center>
	<form action="RegisterAction.jsp" method="post">
	<h2>Welcome Sign Up Page</h2>
	<table>
	<tr>
		<td><input type="number" name="uid" placeholder="Enter User Id"> </td	>
	</tr>
	<tr>
		<td><input type="password" name="pa" placeholder="Enter Password"> </td	>
	</tr>
	<tr>
		<td><input type="text" name="fn" placeholder="Enter FullName"> </td	>
	</tr>
	<tr>
		<td><input type="email" name="em" placeholder="Enter Email"> </td	>
	</tr>
	<tr>
		<td><label>Country</label>
			<select name="country">
				<optgroup label="Asia">
					<option value="India">India</option>
					<option value="Nepal">Nepal</option>
					<option value="Pakistan">Pakistan</option>
					<option value="Russia">Russia</option>
				</optgroup>
				<optgroup label="Europe">
					<option value="England">England</option>
					<option value="Londan">Londan</option>
					<option value="Gremany">Germany</option>
					<option value="France">France</option>
				</optgroup>
			</select> 
		
		</td>
	</tr>
	<tr>
		<td>
		<label>Gender</label>
		<input type="radio" name="gn" value="Male">Male
		<input type="radio" name="gn" value="Female">Female 
		</td>
	</tr>
	<tr>
		<td style="text-align: center;"> <input type="submit" value="Sign Up"> </td>
	</tr>
		
	</table>
	</form>
	
	<% String msg=request.getParameter("msg");
	if("valid".equals(msg)){
	%><h3 style="color: green;">Account is Created Successfully</h3>
	<%}
	if("invalid".equals(msg)){
	%><h3 style="color: purple;">Account is Not Created Please check and enter valid details</h3>
	<%} 
	if("error".equals(msg)){
	%><h3 style="color: red;">Something went wrong</h3>
	<%} %>
	
	</center>
</body>
</html>