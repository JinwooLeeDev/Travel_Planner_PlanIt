<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
String username = (String) session.getAttribute("username");
String userName = (String) session.getAttribute("userName");
if (username == null || userName == null) {
    response.sendRedirect("login.jsp");
    return;
}

List<Map<String, String>> schedules = new ArrayList<>();

try {
    Class.forName("org.mariadb.jdbc.Driver");
    Connection conn = travelConnection();

    String sql = "SELECT id, name, start_date, end_date FROM schedules WHERE username = ?";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, username);
    ResultSet rs = pstmt.executeQuery();

    while (rs.next()) {
        Map<String, String> schedule = new HashMap<>();
        schedule.put("id", rs.getString("id"));
        schedule.put("name", rs.getString("name"));
        schedule.put("start", rs.getString("start_date"));
        schedule.put("end", rs.getString("end_date"));
        schedules.add(schedule);
    }

    rs.close(); pstmt.close(); conn.close();
} catch (Exception e) {
    e.printStackTrace();
}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>게시글 작성 | Plan It</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=Noto+Sans+KR&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Noto Sans KR', sans-serif;
      background: #ffffff;
      margin: 0;
      padding: 0;
    }

    h2 {
      color: #3366cc;
      text-align: center;
      font-family: 'Playfair Display', serif;
      margin-top: 40px;
    }

    form {
      background: #ffffff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 0 10px rgba(0,0,0,0.05);
      max-width: 700px;
      margin: 30px auto;
    }

    label {
      display: block;
      margin-top: 20px;
      font-weight: bold;
      color: #333;
    }

    input[type="text"],
    textarea,
    select {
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
      background: #3366cc;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      cursor: pointer;
    }

    button:hover {
      background: #1f3fa1;
    }
  </style>
</head>
<body>

<jsp:include page="header.jsp" />

<h2>게시글 작성</h2>

<form action="submit_post.jsp" method="post">
  <label for="scheduleId">공유할 일정 선택</label>
  <select name="scheduleId" id="scheduleId" required>
    <option value="">일정을 선택하세요</option>
    <% for (Map<String, String> s : schedules) { %>
      <option value="<%= s.get("id") %>">
        <%= s.get("name") %> (<%= s.get("start") %> ~ <%= s.get("end") %>)
      </option>
    <% } %>
  </select>

  <label for="title">게시글 제목</label>
  <input type="text" name="title" id="title" required />

  <label for="content">내용</label>
  <textarea name="content" id="content" required></textarea>

  <label for="tags">태그 (쉼표로 구분)</label>
  <input type="text" name="tags" id="tags" placeholder="#힐링여행, #혼자여행" />

  <button type="submit">공유하기</button>
</form>

</body>
</html>
