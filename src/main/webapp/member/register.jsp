<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="../include/header.jsp"%>
<div class="container mt-3">
	<form action="register" method="post">
		<div class="mb-3 mt-3">
			<label for="name" class="form-label">Name:</label> <input type="text"
				class="form-control" id="name" placeholder="Enter email" name="name">
		</div>
		<div class="mb-3 mt-3">
			<label for="email" class="form-label">Email:</label> <input
				type="email" class="form-control" id="email"
				placeholder="Enter email" name="email">
		</div>
		<div class="row mb-3 mt-3">
			<div class="col">
				<label for="userid" class="form-label">UserID:</label> <input
					type="text" class="form-control" id="userid"
					placeholder="Enter userid" name="userid">
			</div>
			<div class="col align-self-end">
				<button type="button" class="btn btn-primary" id="idCheckBtn">
					중복확인</button>
			</div>
		</div>
		<div></div>
		<div class="mb-3 mt-3">
			<label for="phone" class="form-label">Phone:</label> <input type=text
				class="form-control" id="phone" placeholder="Enter phone"
				name="phone">
		</div>
		<div class="mb-3">
			<label for="pwd" class="form-label">Password:</label> <input
				type="password" class="form-control" id="pwd"
				placeholder="Enter password" name="pwd">
		</div>
		<div class="form-check-inline">
			<input type="radio" class="form-check-input" id="radio1" name="admin"
				value="0" checked>일반회원<label class="form-check-label"
				for="radio1"></label>
		</div>
		<div class="form-check-inline">
			<input type="radio" class="form-check-input" id="radio2" name="admin"
				value="option2">관리자<label class="form-check-label"
				for="radio2"></label>
		</div>
		<button type="submit" class="btn btn-primary">Submit</button>
	</form>
</div>
</body>
</html>