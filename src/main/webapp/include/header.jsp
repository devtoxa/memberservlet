<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title></title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script
	src="https://cdn.jsdelivr.net/npm/jquery@4.0.0/dist/jquery.min.js"></script>
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
	<nav class="navbar navbar-expand-sm bg-dark navbar-dark">
		<div class="container-fluid">
			<ul class="navbar-nav">
				<li class="nav-item"><a class="nav-link active"
					href="/index.jsp">Home</a></li>
				<c:if test="${empty sessionScope.suser }">
					<li class="nav-item"><a class="nav-link" href="/member/login">로그인</a></li>
				</c:if>
				<li class="nav-item"><a class="nav-link"
					href="/member/register">회원가입</a></li>
				<li class="nav-item"><a class="nav-link" href="/member/list">전체보기</a></li>

				<!-- <li class="nav-item"><a class="nav-link disabled" href="#">Disabled</a>
			</li> -->
			</ul>
		</div>
	</nav>