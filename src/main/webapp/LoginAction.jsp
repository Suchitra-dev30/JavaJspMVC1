<%@page import="java.util.List"%>
<%@page import="com.model.DAO"%>
<%@page import="com.model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LoginAction Page</title>
</head>
<body>
<%
try{
	String uid=request.getParameter("uid");
	Long userId=Long.parseLong(uid);
	String password=request.getParameter("pa");
	
	Data d=new Data();
	d.setUserId(userId);
	d.setPassword(password);
	
	List li=DAO.validate(d);
	
	if(li.contains(userId)  && li.contains(password)){
		session.setAttribute("uid", uid);
		response.sendRedirect("FetchAction.jsp?uid="+uid);
	}else{
		response.sendRedirect("Login.jsp?msg=invalid");
	}
	
	
	
}catch(Exception e){
	e.printStackTrace();
	response.sendRedirect("Login.jsp?msg=error");
}

%>

</body>
</html>