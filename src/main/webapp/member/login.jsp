<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ include file="../include/header.jsp"%>
<div class="container mt-3">
	<form method="post">
		<div class="row mb-3 mt-3">
			<div class="col">
				<label for="userid" class="form-label">UserID:</label> <input
					type="text" class="form-control" id="userid"
					placeholder="Enter userid" name="userid">
			</div>
		</div>
		<div class="mb-3">
			<label for="pwd" class="form-label">Password:</label> <input
				type="password" class="form-control" id="pwd"
				placeholder="Enter password" name="pwd">
		</div>
		<button type="button" id="loginBtn" class="btn btn-primary">Submit</button>
	</form>
</div>
<script>
	$("#loginBtn").click(function() {
		$.ajax({
			type : "post",
			url : "/member/login",
			data : {
				"userid" : $("#userid").val(),
				"pwd" : $("#pwd").val()
			},
			success : function(resp) {
				console.log(resp);
				if ( resp.trim() == -1){
					alert("회원이 아닙니다. 회원가입하세요");
				}else if ( resp.trim() == 0){
					location.href="/member/login"
				}
				else if ( resp.trim() == 1){
					location.href="/member/login"
					
				}
				else if ( resp.trim() == 2){
					alert("비밀번호를 확인하세요")
				}
				
			},
			error : function(e) {
				alert("error" + e);
			}
		})
	});
</script>
</body>
</html>