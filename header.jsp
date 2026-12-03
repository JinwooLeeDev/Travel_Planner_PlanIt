<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
  String userName = (String) session.getAttribute("userName");
%>

<!-- ✅ Pretendard 폰트 (한 번만 로드되도록 각 페이지 <head>에 포함 권장) -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/variable/pretendardvariable-dynamic-subset.css" />

<!-- ✅ 헤더 전용 스타일 -->
<style>
  header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 20px 40px;
    background: #ffffff;
    border-bottom: 1px solid #ddd;
    font-family: 'Pretendard Variable', sans-serif;
  }

  header img {
    height: 60px;
  }

  nav a {
    margin-left: 20px;
    text-decoration: none;
    color: #000;
    font-weight: bold;
    font-size: 16px;
    position: relative;
    transition: all 0.3s ease;
  }

  nav a:hover {
    color: #003366;
    font-size: 17px;
  }

  nav a::after {
    content: '';
    position: absolute;
    left: 0;
    bottom: -4px;
    width: 0%;
    height: 2px;
    background-color: #003366;
    transition: width 0.3s ease;
  }

  nav a:hover::after {
    width: 100%;
  }

  nav span {
    margin-left: 16px;
    font-size: 15px;
    color: #555;
  }
</style>

<!-- ✅ 헤더 구조 -->
<header>
  <a href="/index.jsp" style="display: flex; align-items: center; gap: 16px; text-decoration: none;">
    <img src="/logo.png" alt="Plan It 로고" />
    <h1 style="color:#003366; margin: 0;">Plan It</h1>
  </a>
  <nav>
    <% if (userName == null) { %>
      <a href="#" id="navLoginBtn">로그인</a>
    <% } else { %>
      <span>👋 <%= userName %>님</span>
      <a href="/logout.jsp">로그아웃</a>
      <a href="/profile.jsp">내 정보</a>
    <% } %>
    <a href="/board.jsp">게시판</a>
    <a href="/my_plans.jsp" id="myPlansBtn">내 여행</a>
  </nav>
</header>
