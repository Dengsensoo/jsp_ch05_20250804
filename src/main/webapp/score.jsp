<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html> <!-- 모든 페이지에는 request 객체가 담겨있다. -->
<head> <!-- validation은 Front에서 처리한다. -->
<meta charset="UTF-8">
<title>점수 입력</title>
<script type="text/javascript">
	function scoreCheck() {
		if(document.scoreForm.kor.value.length == 0 || document.scoreForm.eng.value.length == 0 || document.scoreForm.kor.value.length == 0);
			alert("점수는 필수 입력 사항입니다.");
			return false;
		}
		// document.scoreForm.submit();
	}
</script>
</head>
<body>
	<h2>점수 입력</h2>
	<hr>
	<form action="scoreOk.ksp" name="scoreForm" onsubmit="return scoreCheck()">
		국어 : <input type="text" name="kor"><br><br>
		영어 : <input type="text" name="eng"><br><br>
		수학 : <input type="text" name="math"><br><br>
		<input type="submit" value="점수입력"> <!-- 점수 입력을 누르면 request 객체에 담아서 서버의 scoreOk.jsp에 넘김 -->
	</form>
</body>
</html>