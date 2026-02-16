<%@page import="com.model.Data"%>
<%@page import="com.model.DAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Action</title>
</head>
<body>

<%
	// Java Code
	try{
	String uid=request.getParameter("uid");
	Long userId=Long.parseLong(uid);
	String password=request.getParameter("pa");
	String fullName=request.getParameter("fn");
	String email=request.getParameter("em");
	String country=request.getParameter("country");
	String gender=request.getParameter("gn");
	
	Data d=new Data();
	
	d.setUserId(userId);
	d.setPassword(password);
	d.setFullName(fullName);
	d.setEmail(email);
	d.setCountry(country);
	d.setGender(gender);
	
	int res=DAO.insert(d);
	
	if(res>0){
		response.sendRedirect("Register.jsp?msg=valid");
	}else{
		response.sendRedirect("Register.jsp?msg=invalid");
	}
	
	}catch(Exception e){
		e.printStackTrace();
		response.sendRedirect("Register.jsp?msg=error");
	}
	/*
	out.print(uid);
	out.print(password);
	out.print(fullName);
	out.print(email);
	out.print(country);
	out.print(gender);
	out.print(  DAO.myCon());
	*/
	
	
%>
</body>
</html>