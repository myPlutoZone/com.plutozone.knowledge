<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Hello JSP</title>
</head>
<body>
	<h1>Hello, World!</h1>
	<%
		String name = "홍길동";
		out.println("<p>안녕하세요, " + name + "님!</p>");
	%>
	<p>현재 날짜와 시간:</p>
	<%= new java.util.Date() %>
</body>
</html>