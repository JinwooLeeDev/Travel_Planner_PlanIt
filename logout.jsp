<%
  session.invalidate(); // 세션 초기화
  response.sendRedirect("/"); // 메인 페이지로 이동
%>
