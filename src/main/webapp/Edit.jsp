<%@page import="com.model.DAO"%>
<%@page import="com.model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile Page</title>
</head>
<body>
<%
try{
	String uid=request.getParameter("uid");
	Long userId=Long.parseLong(uid);
	String password=request.getParameter("pa");
	String fullName=request.getParameter("fn");
	String email=request.getParameter("em");
	String country=request.getParameter("cntry");
	String gender=request.getParameter("gn");
	
	Data d=new Data();
	d.setUserId(userId);
	d.setPassword(password);
	d.setFullName(fullName);
	d.setEmail(email);
	d.setCountry(country);
	d.setGender(gender);
	
	int res=DAO.update(d);
	if(res>0){
		response.sendRedirect("Login.jsp?msg=update");
	}else{
		response.sendRedirect("Login.jsp?msg=noupdate");
	}
	
}catch(Exception e){
	e.printStackTrace();
	response.sendRedirect("Login.jsp?msg=error");
}

%>
</body>
</html>