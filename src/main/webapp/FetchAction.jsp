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
<title>Fetch Action</title>
</head>
<body>
<%
	String uid=(String)session.getAttribute("uid");
	Long userId=Long.parseLong(uid);
	Data d=new Data();
	d.setUserId(userId);
	
	List li=DAO.fetch(d);
	
	ListIterator ii=li.listIterator();
	
	while(ii.hasNext()){
		Data d2=(Data)ii.next();
	%>
	<center>
	<table border="1px">
		<tr>
			<th> UserId </th>
			<th> Password </th>
			<th> FullName </th>
			<th> Email </th>
			<th> Country </th>
			<th> Gender </th>
			<th> Edit </th>
			<th> Delete </th>
		</tr>
		<tr>
			<td> <%=d2.getUserId()%> </td>
			<td> <%=d2.getPassword()%> </td>
			<td> <%=d2.getFullName()%> </td>
			<td> <%=d2.getEmail()%> </td>
			<td> <%=d2.getCountry()%> </td>
			<td> <%=d2.getGender()%> </td>
			<td> <a href="EditAction.jsp?uid=<%=d2.getUserId()%>">Edit</a> </td>
			<td>  <a href="DeleteAction.jsp?uid=<%=d2.getUserId()%>">Delete</a></td>
		</tr>
	</table><br><br>
	
	<button type="button"id="logout"><a href="EndAction.jsp">Logout</a></button>
			
	</center>
	<%} %>
	


</body>
</html>