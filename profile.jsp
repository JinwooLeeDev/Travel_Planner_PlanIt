<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8");

String userName = (String) session.getAttribute("userName");
String username = (String) session.getAttribute("username");

if (userName == null || username == null) {
    response.sendRedirect("/login.jsp");
    return;
}

String phone = "";
Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    String sql = "SELECT phone FROM register WHERE username = ?";
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, username);
    rs = pstmt.executeQuery();

    if (rs.next()) {
        phone = rs.getString("phone");
    }
} catch (Exception e) {
    e.printStackTrace();
} finally {
    if (rs != null) try { rs.close(); } catch (Exception e) {}
    if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
    if (conn != null) try { conn.close(); } catch (Exception e) {}
}
%>

<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>내 정보 | Plan It</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/variable/pretendardvariable-dynamic-subset.css" />
  <style>
    body {
      margin: 0;
      background: #ffffff;
      font-family: 'Pretendard Variable', sans-serif;
      color: #333;
    }

    header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 20px 40px;
      background: #ffffff;
      border-bottom: 1px solid #ddd;
    }

    header a.logo-link {
      display: flex;
      align-items: center;
      gap: 16px;
      text-decoration: none;
    }

    header img {
      height: 60px;
    }

    header h1 {
      color: #003366;
      font-family: 'Pretendard Variable', sans-serif;
      font-size: 24px;
      margin: 0;
    }

    nav a {
      margin-left: 20px;
      text-decoration: none;
      color: #003366;
      font-weight: bold;
      font-size: 16px;
      position: relative;
      transition: all 0.3s ease;
    }

    nav a:hover {
      color: #001f4d;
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
      color: #555;
      font-weight: normal;
      font-size: 15px;
    }

    .container {
      max-width: 600px;
      background: #fff;
      margin: 40px auto;
      padding: 40px 30px;
      border-radius: 12px;
      box-shadow: 0 0 10px rgba(0,0,0,0.06);
    }

    h2 {
      font-size: 28px;
      color: #003366;
      text-align: center;
      margin-bottom: 30px;
    }

    .info {
      margin-bottom: 30px;
    }

    .info p {
      margin-bottom: 12px;
      font-size: 15px;
    }

    label {
      font-weight: bold;
      font-size: 14px;
      display: block;
      margin-bottom: 6px;
      color: #003366;
    }

    input {
      width: 100%;
      padding: 12px;
      margin-bottom: 16px;
      border-radius: 8px;
      border: 1px solid #ccc;
      font-size: 14px;
      box-sizing: border-box;
    }

    button {
      background: #003366;
      color: white;
      padding: 12px;
      border: none;
      border-radius: 8px;
      font-size: 15px;
      font-weight: bold;
      cursor: pointer;
      width: 100%;
      transition: background 0.3s ease;
    }

    button:hover {
      background: #001f4d;
    }
  </style>
</head>
<body>

<!-- ✅ 통일된 헤더 -->
<header>
  <a href="/index.jsp" class="logo-link">
    <img src="/logo.png" alt="Plan It 로고" />
    <h1>Plan It</h1>
  </a>
  <nav>
    <span>👋 <%= userName %>님</span>
    <a href="/logout.jsp">로그아웃</a>
    <a href="/profile.jsp">내 정보</a>
    <a href="/board.jsp">게시판</a>
    <a href="/my_plans.jsp">내 여행</a>
  </nav>
</header>

<!-- ✅ 본문 -->
<div class="container">
  <h2>내 정보</h2>

  <div class="info">
    <p><strong>이름:</strong> <%= userName %></p>
    <p><strong>아이디:</strong> <%= username %></p>
    <p><strong>전화번호:</strong> <%= phone %></p>
  </div>

  <form method="post" action="/change-password.jsp">
    <label for="currentPw">현재 비밀번호</label>
    <input type="password" name="currentPw" id="currentPw" required>

    <label for="newPw">새 비밀번호</label>
    <input type="password" name="newPw" id="newPw" required>

    <button type="submit">비밀번호 변경</button>
  </form>
</div>

</body>
</html>
