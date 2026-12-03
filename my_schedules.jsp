<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
String username = (String) session.getAttribute("username");
if (username == null) {
    out.println("<p>로그인 필요</p>");
    return;
}

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;
%>
<!DOCTYPE html>
<html lang="ko">
<head><meta charset="UTF-8"><title>내 일정 보기</title></head>
<body>
<h2>내 일정 목록</h2>
<%
try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    String sql = "SELECT id, name, start_date, end_date, tags FROM schedules WHERE username = ? ORDER BY created_at DESC";
    ps = conn.prepareStatement(sql);
    ps.setString(1, username);
    rs = ps.executeQuery();

    while (rs.next()) {
        int scheduleId = rs.getInt("id");
%>
<hr>
<p><strong><%= rs.getString("name") %></strong></p>
<p>기간: <%= rs.getDate("start_date") %> ~ <%= rs.getDate("end_date") %></p>
<p>태그: <%= rs.getString("tags") %></p>

<!-- 장소 목록 표시 -->
<ul>
<%
        PreparedStatement ps2 = conn.prepareStatement("SELECT day, name, address, memo FROM schedule_places WHERE schedule_id = ? ORDER BY day");
        ps2.setInt(1, scheduleId);
        ResultSet rs2 = ps2.executeQuery();
        while (rs2.next()) {
%>
    <li>Day <%= rs2.getInt("day") %>: <%= rs2.getString("name") %> (<%= rs2.getString("address") %>) 
        <% if (rs2.getString("memo") != null && !rs2.getString("memo").isEmpty()) { %>
            - 메모: <%= rs2.getString("memo") %>
        <% } %>
    </li>
<%
        }
        rs2.close();
        ps2.close();
    }
} catch (Exception e) {
    out.println("에러: " + "Request processing failed.");
} finally {
    if (rs != null) try { rs.close(); } catch(Exception e) {}
    if (ps != null) try { ps.close(); } catch(Exception e) {}
    if (conn != null) try { conn.close(); } catch(Exception e) {}
}
%>
</ul>
</body>
</html>
