<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
String username = (String) session.getAttribute("username");
String userName = (String) session.getAttribute("userName");
String postIdParam = request.getParameter("id");

if (postIdParam == null) {
    response.sendRedirect("board.jsp");
    return;
}

int postId = Integer.parseInt(postIdParam);

String title = "", content = "", author = "";
Timestamp createdAt = null;
int scheduleId = -1;

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

List<Map<String, String>> places = new ArrayList<>();

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    String sql = "SELECT p.title, p.content, p.created_at, p.schedule_id, p.username FROM posts p WHERE p.id = ?";
    pstmt = conn.prepareStatement(sql);
    pstmt.setInt(1, postId);
    rs = pstmt.executeQuery();

    if (rs.next()) {
        title = rs.getString("title");
        content = rs.getString("content");
        createdAt = rs.getTimestamp("created_at");
        author = rs.getString("username");
        scheduleId = rs.getInt("schedule_id");
    }

    rs.close();
    pstmt.close();

    if (scheduleId != -1) {
        String placeSql = "SELECT day, name, address, memo FROM schedule_places WHERE schedule_id = ? ORDER BY day ASC";
        pstmt = conn.prepareStatement(placeSql);
        pstmt.setInt(1, scheduleId);
        rs = pstmt.executeQuery();

        while (rs.next()) {
            Map<String, String> place = new HashMap<>();
            place.put("day", rs.getString("day"));
            place.put("name", rs.getString("name"));
            place.put("address", rs.getString("address"));
            place.put("memo", rs.getString("memo"));
            places.add(place);
        }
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
  <title><%= title %> | 게시글 보기</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/variable/pretendardvariable-dynamic-subset.css" />
  <style>
    body {
      font-family: 'Pretendard Variable', sans-serif;
      background: #ffffff;
      padding: 0;
      margin: 0;
      color: #333;
    }

    header {
      background: #ffffff;
      padding: 20px 40px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      border-bottom: 1px solid #ddd;
    }

    header a.logo-link {
      display: flex;
      align-items: center;
      gap: 12px;
      text-decoration: none;
    }

    header img {
      height: 60px;
    }

    header h1 {
      color: #003366;
      font-size: 26px;
      margin: 0;
    }

    nav a {
      margin-left: 20px;
      color: #003366;
      text-decoration: none;
      font-weight: bold;
      font-size: 15px;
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

    .container {
      max-width: 800px;
      margin: 40px auto;
      background: #fff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 0 10px rgba(0,0,0,0.06);
    }

    h2 {
      font-size: 26px;
      color: #003366;
      margin-bottom: 10px;
    }

    .meta {
      color: #777;
      font-size: 14px;
      margin-bottom: 30px;
    }

    .btn {
      background: #003366;
      color: white;
      border: none;
      padding: 10px 20px;
      font-size: 14px;
      border-radius: 8px;
      cursor: pointer;
      margin-right: 5px;
      text-decoration: none;
    }

    .btn:hover {
      background: #001f4d;
    }

    .comment-box, .comments, .schedule-places {
      margin-top: 50px;
    }

    textarea {
      width: 100%;
      padding: 10px;
      border-radius: 8px;
      border: 1px solid #ccc;
      font-family: inherit;
      font-size: 14px;
      margin-bottom: 10px;
    }

    .comment {
      border-top: 1px dashed #ccc;
      padding: 10px 0;
    }

    .comment small {
      color: #777;
      font-size: 13px;
    }

    .comment strong {
      color: #333;
    }

    ul.schedule-list {
      list-style: none;
      padding: 0;
    }

    ul.schedule-list li {
      margin-bottom: 10px;
    }
  </style>
</head>
<body>

<!-- ✅ 공통 헤더 -->
<header>
  <a href="/index.jsp" class="logo-link">
    <img src="/logo.png" alt="Plan It 로고" />
    <h1>Plan It</h1>
  </a>
  <nav>
    <a href="/board.jsp"> 커뮤니티</a>
    <a href="/my_plans.jsp"> 내 여행</a>
    <a href="/profile.jsp"> 내 정보</a>
    <a href="/logout.jsp"> 로그아웃</a>
  </nav>
</header>

<div class="container">
  <h2><%= title %></h2>
  <div class="meta">작성자: <strong><%= author %></strong> | 작성일: <%= createdAt %></div>
  <p><%= content.replaceAll("\n", "<br>") %></p>

  <% if (username != null && username.equals(author)) { %>
    <div style="margin-top: 20px;">
      <a href="edit_post.jsp?id=<%= postId %>" class="btn">수정</a>
      <a href="delete_post.jsp?id=<%= postId %>" class="btn" onclick="return confirm('정말 삭제하시겠습니까?')">삭제</a>
    </div>
  <% } %>

  <% if (username != null && scheduleId != -1) { %>
  <form method="post" action="copy_schedule.jsp" style="margin-top: 30px;">
    <input type="hidden" name="original_schedule_id" value="<%= scheduleId %>">
    <label for="newTitle"><strong>✏️ 내 일정으로 가져오기 (제목 입력)</strong></label><br>
    <input type="text" name="new_title" id="newTitle" required placeholder="예: 부산 여행 복사본" style="width: 70%; padding: 8px; margin: 10px 0; border: 1px solid #ccc; border-radius: 6px;">
    <button type="submit" class="btn">+ 내 일정으로 추가</button>
  </form>
<% } %>

  <% if (!places.isEmpty()) { %>
    <div class="schedule-places">
      <h3>📍 일정에 포함된 장소</h3>
      <ul class="schedule-list">
        <% for (Map<String, String> place : places) { %>
          <li>
            <strong>Day <%= place.get("day") %></strong> -
            <%= place.get("name") %> (<%= place.get("address") %>)
            <% if (place.get("memo") != null && !place.get("memo").isEmpty()) { %>
              - <em><%= place.get("memo") %></em>
            <% } %>
          </li>
        <% } %>
      </ul>
    </div>
  <% } %>

  <!-- 댓글 작성 -->
  <div class="comment-box">
    <h3>💬 댓글</h3>
    <% if (username != null) { %>
    <form method="post" action="addComment.jsp">
      <input type="hidden" name="post_id" value="<%= postId %>">
      <textarea name="content" rows="4" required placeholder="댓글을 입력하세요."></textarea>
      <br>
      <button type="submit" class="btn">댓글 작성</button>
    </form>
    <% } else { %>
    <p>댓글을 작성하려면 <a href="login.jsp">로그인</a>이 필요합니다.</p>
    <% } %>
  </div>

  <!-- 댓글 목록 -->
  <div class="comments">
    <%
      try {
        Class.forName("org.mariadb.jdbc.Driver");
        conn = travelConnection();
        String commentSql = "SELECT id, username, content, created_at FROM comments WHERE post_id = ? ORDER BY created_at DESC";
        pstmt = conn.prepareStatement(commentSql);
        pstmt.setInt(1, postId);
        rs = pstmt.executeQuery();

        while (rs.next()) {
          int commentId = rs.getInt("id");
          String commentAuthor = rs.getString("username");
          String commentContent = rs.getString("content");
          Timestamp commentCreatedAt = rs.getTimestamp("created_at");
    %>
      <div class="comment" id="comment-<%= commentId %>">
        <p><strong><%= commentAuthor %></strong></p>
        <small><%= commentCreatedAt %></small>

        <% if (username != null && username.equals(commentAuthor)) { %>
          <div id="comment-text-<%= commentId %>">
            <p><%= commentContent.replaceAll("\n", "<br>") %></p>
            <button class="btn" style="font-size:12px;" onclick="enableEdit(<%= commentId %>)">수정</button>
            <a href="delete_comment.jsp?id=<%= commentId %>" class="btn" style="font-size:12px;" onclick="return confirm('댓글을 삭제하시겠습니까?');">삭제</a>
          </div>

          <form id="comment-form-<%= commentId %>" method="post" action="update_comment.jsp" style="display:none;">
            <input type="hidden" name="id" value="<%= commentId %>">
            <input type="hidden" name="post_id" value="<%= postId %>">
            <textarea name="content" rows="3"><%= commentContent %></textarea>
            <button type="submit" class="btn" style="font-size:12px;">저장</button>
            <button type="button" class="btn" style="font-size:12px;" onclick="cancelEdit(<%= commentId %>)">취소</button>
          </form>
        <% } else { %>
          <p><%= commentContent.replaceAll("\n", "<br>") %></p>
        <% } %>
      </div>
    <%
        }
      } catch (Exception e) {
        out.println("<p style='color:red;'>댓글 불러오기 오류: " + "Request processing failed." + "</p>");
      } finally {
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
        if (conn != null) try { conn.close(); } catch (Exception e) {}
      }
    %>
  </div>
</div>

<script>
function enableEdit(id) {
  document.getElementById("comment-text-" + id).style.display = "none";
  document.getElementById("comment-form-" + id).style.display = "block";
}
function cancelEdit(id) {
  document.getElementById("comment-form-" + id).style.display = "none";
  document.getElementById("comment-text-" + id).style.display = "block";
}
</script>

</body>
</html>
