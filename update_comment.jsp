<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8");

String username = (String) session.getAttribute("username");
String commentIdParam = request.getParameter("id");
String postIdParam = request.getParameter("post_id");
String content = request.getParameter("content");

if (username == null || commentIdParam == null || postIdParam == null) {
    response.sendRedirect("login.jsp");
    return;
}

int commentId = Integer.parseInt(commentIdParam);
int postId = Integer.parseInt(postIdParam);

try {
    Class.forName("org.mariadb.jdbc.Driver");
    Connection conn = travelConnection();
    String sql = "UPDATE comments SET content=? WHERE id=? AND username=?";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, content);
    pstmt.setInt(2, commentId);
    pstmt.setString(3, username);
    pstmt.executeUpdate();
    conn.close();
    response.sendRedirect("post_detail.jsp?id=" + postId);
} catch (Exception e) {
    e.printStackTrace();
    out.println("<p style='color:red;'>댓글 수정 중 오류가 발생했습니다.<br>" + "Request processing failed." + "</p>");
}
%>
