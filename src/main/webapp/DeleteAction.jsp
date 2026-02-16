<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.model.DAO" %>
<%@ page import="com.model.Data" %>



<%
    String uid = request.getParameter("uid");

    if (uid == null || uid.trim().equals("")) {
        out.println("<h3 style='color:red'>Invalid User ID</h3>");
        return;
    }

    long userId = Long.parseLong(uid);
    Data d = new Data();
    d.setUserId(userId);

    int res = DAO.delete(d);

    if (res > 0) {
        response.sendRedirect("Login.jsp?msg=valid");
    } else {
        out.println("FetchAction.jsp?msg=invalid");
    }
%>

    