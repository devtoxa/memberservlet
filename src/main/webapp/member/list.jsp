<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ include file="../include/header.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>전체보기</title>
</head>
<body>
	<table>
		<tr>
			<td>이름</td>
			<td>아이디</td>
			<td>이메일</td>
			<td>연락처</td>
			<td>구분</td>
		</tr>
		<c:forEach items="${arr}" var="m">
			<tr>
				<td>${m.name }</td>
				<td>${m.userid }</td>
				<td>${m.email }</td>
				<td>${m.phone }</td>
				<td>${m.admin }</td>
			</tr>
		</c:forEach>
	</table>
</body>
</html>