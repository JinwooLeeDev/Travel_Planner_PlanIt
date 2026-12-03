<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
String userName = (String) session.getAttribute("userName");
String username = (String) session.getAttribute("username");
boolean isLoggedIn = (userName != null && username != null);

String filter = request.getParameter("filter");
String keyword = request.getParameter("q");
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>여행 게시판 | Plan It</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/variable/pretendardvariable-dynamic-subset.css" />
  <style>
    body {
      font-family: 'Pretendard Variable', sans-serif;
      background: #ffffff;
      margin: 0;
      padding: 0;
      color: #333;
    }

    .container {
      max-width: 900px;
      margin: 60px auto;
      padding: 0 20px;
    }

    h2 {
      color: #003366;
      font-size: 30px;
      margin-bottom: 30px;
      text-align: center;
    }

    .post {
      background: #f8f8f8;
      padding: 24px 20px;
      margin-bottom: 24px;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.05);
      transition: box-shadow 0.3s ease;
    }
    .post:hover {
      box-shadow: 0 4px 16px rgba(0,0,0,0.1);
    }
    .post h3 {
      margin-top: 0;
      font-size: 20px;
      color: #003366;
    }
    .post h3 a {
      color: inherit;
      text-decoration: none;
    }
    .post h3 a:hover { text-decoration: underline; }
    .post small {
      color: #777;
      font-size: 13px;
    }

    .share-btn {
      display: inline-block;
      margin-bottom: 30px;
      padding: 12px 24px;
      background: #003366;
      color: white;
      text-decoration: none;
      border-radius: 8px;
      font-weight: bold;
      font-size: 15px;
      transition: background 0.3s ease;
    }
    .share-btn:hover {
      background: #001f4d;
    }

    #loginModal {
      display: none;
      position: fixed;
      top: 0; left: 0;
      width: 100%; height: 100%;
      background-color: rgba(0,0,0,0.4);
      z-index: 999;
    }

    #loginModal .modal-content {
      background: #fff;
      width: 320px;
      margin: 100px auto;
      padding: 24px;
      border-radius: 12px;
      position: relative;
    }

    #loginModal h3 { margin-top: 0; color: #003366; }
    #loginModal input {
      width: 100%;
      padding: 8px;
      margin-bottom: 12px;
      border: 1px solid #ccc;
      border-radius: 6px;
    }
    #loginModal button[type="submit"] {
      width: 100%;
      padding: 10px;
      background: #003366;
      color: white;
      border: none;
      border-radius: 6px;
      cursor: pointer;
    }
    #loginModal .close-btn {
      position: absolute;
      top: 8px;
      right: 12px;
      background: none;
      border: none;
      font-size: 18px;
      color: #666;
      cursor: pointer;
    }
  </style>
</head>
<body>

<!-- ✅ 공통 헤더 삽입 -->
<jsp:include page="header.jsp" />

<div class="container">
  <h2>여행 공유 게시판</h2>

  <!-- 🔍 검색창 -->
  <form method="get" action="board.jsp" style="text-align:center; margin-top: 20px; margin-bottom: 30px;">
    <select name="filter" style="padding: 8px 10px; font-size: 14px; border-radius: 6px; border: 1px solid #ccc;">
      <option value="title" <%= "title".equals(filter) ? "selected" : "" %>>제목</option>
      <option value="author" <%= "author".equals(filter) ? "selected" : "" %>>작성자</option>
      <option value="tags" <%= "tags".equals(filter) ? "selected" : "" %>>태그</option>
      <option value="comment" <%= "comment".equals(filter) ? "selected" : "" %>>댓글 내용</option>
    </select>
    <input type="text" name="q" value="<%= keyword != null ? keyword : "" %>" 
           placeholder="검색어를 입력하세요"
           style="width: 300px; padding: 8px; font-size: 14px; border-radius: 6px; border: 1px solid #ccc; margin: 0 10px;" />
    <button type="submit" class="share-btn" style="padding: 8px 20px;">🔍 검색</button>
  </form>

  <% if (isLoggedIn) { %>
    <a href="/write_post.jsp" class="share-btn">📢 게시글 작성하기</a>
  <% } %>

  <%
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
      Class.forName("org.mariadb.jdbc.Driver");
      conn = travelConnection();

      String baseSql =
        "SELECT p.id, p.title, p.tags, p.created_at, p.username AS author, s.name AS schedulename " +
        "FROM posts p JOIN schedules s ON p.schedule_id = s.id ";

      String whereSql = "";
      if (filter != null && keyword != null && !keyword.trim().isEmpty()) {
        keyword = "%" + keyword.trim() + "%";
        switch (filter) {
          case "title": whereSql = "WHERE p.title LIKE ?"; break;
          case "author": whereSql = "WHERE p.username LIKE ?"; break;
          case "tags": whereSql = "WHERE p.tags LIKE ?"; break;
          case "comment":
            whereSql = "WHERE EXISTS (SELECT 1 FROM comments c WHERE c.post_id = p.id AND c.content LIKE ?)";
            break;
        }
      }

      String sql = baseSql + whereSql + " ORDER BY p.id DESC";
      pstmt = conn.prepareStatement(sql);

      if (whereSql.contains("?")) {
        pstmt.setString(1, keyword);
      }

      rs = pstmt.executeQuery();

      while (rs.next()) {
  %>
    <div class="post">
      <h3><a href="post_detail.jsp?id=<%= rs.getInt("id") %>"><%= rs.getString("title") %></a></h3>
      <small>작성자: <%= rs.getString("author") %> | 일정: <%= rs.getString("schedulename") %></small><br/>
      <small>등록일: <%= rs.getString("created_at") %> | 태그: <%= rs.getString("tags") %></small>
    </div>
  <%
      }
    } catch (Exception e) {
      out.println("<p style='color:red;'>오류 발생: " + "Request processing failed." + "</p>");
    } finally {
      if (rs != null) try { rs.close(); } catch (Exception e) {}
      if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
      if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
  %>
</div>

<!-- 로그인 모달 -->
<div id="loginModal">
  <div class="modal-content">
    <button class="close-btn" onclick="closeLoginModal()">×</button>
    <h3>🔐 로그인</h3>
    <form method="post" action="/login-process.jsp">
      <label for="username">아이디</label>
      <input type="text" name="username" id="username" required />
      <label for="password">비밀번호</label>
      <input type="password" name="password" id="password" required />
      <button type="submit">로그인</button>
    </form>
  </div>
</div>

<script>
  function openLoginModal() {
    document.getElementById("loginModal").style.display = "block";
  }
  function closeLoginModal() {
    document.getElementById("loginModal").style.display = "none";
  }
  window.addEventListener("keydown", function(event) {
    if (event.key === "Escape") closeLoginModal();
  });
</script>

</body>
</html>
