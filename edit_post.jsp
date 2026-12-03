<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8");
String username = (String) session.getAttribute("username");
String postIdParam = request.getParameter("id");

if (username == null || postIdParam == null) {
    response.sendRedirect("login.jsp");
    return;
}

int postId = Integer.parseInt(postIdParam);
String title = "", content = "", tags = "";

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

if ("POST".equalsIgnoreCase(request.getMethod())) {
    title = request.getParameter("title");
    content = request.getParameter("content");
    tags = request.getParameter("tags");

    try {
        Class.forName("org.mariadb.jdbc.Driver");
        conn = travelConnection();
        String sql = "UPDATE posts SET title=?, content=?, tags=? WHERE id=? AND username=?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, title);
        pstmt.setString(2, content);
        pstmt.setString(3, tags);
        pstmt.setInt(4, postId);
        pstmt.setString(5, username);
        pstmt.executeUpdate();
        response.sendRedirect("post_detail.jsp?id=" + postId);
        return;
    } catch (Exception e) {
        e.printStackTrace();
    }
} else {
    try {
        Class.forName("org.mariadb.jdbc.Driver");
        conn = travelConnection();
        String sql = "SELECT title, content, tags FROM posts WHERE id=? AND username=?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, postId);
        pstmt.setString(2, username);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            title = rs.getString("title");
            content = rs.getString("content");
            tags = rs.getString("tags");
        } else {
            response.sendRedirect("board.jsp");
            return;
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>게시글 수정 | Plan It</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/variable/pretendardvariable-dynamic-subset.css" />
  <style>
    body {
      margin: 0;
      font-family: 'Pretendard Variable', sans-serif;
      background: #ffffff;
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

    h1 {
      text-align: center;
      color: #003366;
      margin-top: 40px;
    }

    form {
      background: #fff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 0 10px rgba(0,0,0,0.06);
      max-width: 700px;
      margin: 40px auto;
    }

    label {
      display: block;
      margin-top: 20px;
      font-weight: bold;
      color: #003366;
    }

    input[type="text"], textarea {
      width: 100%;
      padding: 12px;
      margin-top: 6px;
      border: 1px solid #ccc;
      border-radius: 8px;
      box-sizing: border-box;
      font-size: 14px;
    }

    textarea {
      resize: vertical;
      height: 150px;
    }

    button {
      margin-top: 30px;
      padding: 14px 28px;
      background: #003366;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      cursor: pointer;
    }

    button:hover {
      background: #001f4d;
    }
  </style>
</head>
<body>

<!-- 헤더 시작 -->
<header>
  <a href="/index.jsp" style="display: flex; align-items: center; gap: 16px; text-decoration: none;">
    <img src="logo.png" alt="Plan It 로고" />
    <h1 style="color:#003366; margin: 0;">Plan It</h1>
  </a>  
  <%
    String userName = (String) session.getAttribute("userName");
  %>
  <nav>
    <% if (userName == null) { %>
      <a href="login.jsp">로그인</a>
    <% } else { %>
      <span style="color: #555;">👋 <%= userName %>님</span>
      <a href="/logout.jsp">로그아웃</a>
      <a href="/profile.jsp">내 정보</a>
    <% } %>
    <a href="/board.jsp">게시판</a>
    <a href="/my_plans.jsp">내 여행</a>
  </nav>
</header>
<!-- 헤더 끝 -->

<h1>게시글 수정</h1>

<form method="post">
  <label for="title">게시글 제목</label>
  <input type="text" name="title" id="title" value="<%= title %>" required />

  <label for="content">내용</label>
  <textarea name="content" id="content" required><%= content %></textarea>

  <label for="tags">태그 (쉼표로 구분)</label>
  <input type="text" name="tags" id="tags" value="<%= tags %>" placeholder="#힐링여행, #혼자여행" />

  <button type="submit">수정 완료</button>
</form>

</body>
</html>
