<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8"); %>
<%
String username = (String) session.getAttribute("username");
String commentIdParam = request.getParameter("id");

if (username == null || commentIdParam == null) {
    response.sendRedirect("login.jsp");
    return;
}

int commentId = Integer.parseInt(commentIdParam);
int postId = 0;

try {
    Class.forName("org.mariadb.jdbc.Driver");
    Connection conn = travelConnection();

    // post_id 조회
    PreparedStatement ps = conn.prepareStatement("SELECT post_id FROM comments WHERE id=? AND username=?");
    ps.setInt(1, commentId);
    ps.setString(2, username);
    ResultSet rs = ps.executeQuery();
    if (rs.next()) {
        postId = rs.getInt("post_id");
    }
    rs.close();
    ps.close();

    // 삭제
    String sql = "DELETE FROM comments WHERE id=? AND username=?";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    pstmt.setInt(1, commentId);
    pstmt.setString(2, username);
    pstmt.executeUpdate();
    conn.close();

    response.sendRedirect("post_detail.jsp?id=" + postId);
} catch (Exception e) {
    e.printStackTrace();
}
%>
