<%@page import="java.util.ListIterator"%>
<%@page import="java.util.List"%>
<%@page import="com.model.DAO"%>
<%@page import="com.model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Action Page</title>
</head>
<body>
<%
	String uid=request.getParameter("uid");
	
	Long userId=Long.parseLong(uid);
	
	Data d=new Data();
	d.setUserId(userId);
	
	List li=DAO.fetch(d);
	
	ListIterator ii=li.listIterator();
	
	while(ii.hasNext()){
		Data d2=(Data)ii.next();	
	%>
	<center>
	<form action="Edit.jsp">
	<table border="1px">
		<tr>
		<th>User Id</th><td> <input type="number" name="uid" value="<%=d2.getUserId() %>" > </td>
		</tr>
		<tr>
		<th>Enter New Password</th><td><input type="text" name="pa" value="<%=d2.getPassword()%>" > </td>
		</tr>
		<tr>
		<th>Enter New FullName</th><td> <input type="text" name="fn" value="<%=d2.getFullName()%>" > </td>
		</tr>
		<tr>
		<th>Enter New Email</th><td> <input type="email" name="em" value="<%=d2.getEmail()%>" > </td>
		</tr>
		<tr>
		<th>Enter New Country</th><td><input type="text" name="cntry" value="<%=d2.getCountry()%>" > </td>
		</tr>
		<tr>
		<th>Enter Gender</th><td> <input type="text" name="gn" value="<%=d2.getGender()%>" > </td>
		</tr>
		<tr> <td colspan="2" style="text-align: center;"> <input type="submit" value="Edit"> </td> </tr>
		
	</table>
	</form>
	</center>
<%} %>
</body>
</html>