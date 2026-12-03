<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8");

String username = (String) session.getAttribute("username");
String userName = (String) session.getAttribute("userName");
if (username == null || userName == null) {
    response.sendRedirect("login.jsp");
    return;
}

String scheduleId = request.getParameter("scheduleId");
String title = request.getParameter("title");
String content = request.getParameter("content");
String tags = request.getParameter("tags");

Connection conn = null;
PreparedStatement pstmt = null;

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    String sql = "INSERT INTO posts (username, schedule_id, title, content, tags, created_at) VALUES (?, ?, ?, ?, ?, NOW())";
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, username);
    pstmt.setInt(2, Integer.parseInt(scheduleId));
    pstmt.setString(3, title);
    pstmt.setString(4, content);
    pstmt.setString(5, tags);
    pstmt.executeUpdate();

    response.sendRedirect("board.jsp");

} catch (Exception e) {
    e.printStackTrace();
    out.println("<p style='color:red;'>오류 발생: " + "Request processing failed." + "</p>");
} finally {
    if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
    if (conn != null) try { conn.close(); } catch (Exception e) {}
}
%>
