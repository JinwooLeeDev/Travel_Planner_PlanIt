<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
String username = (String) session.getAttribute("username");
String postIdParam = request.getParameter("id");

if (username == null || postIdParam == null) {
    response.sendRedirect("login.jsp");
    return;
}

int postId = Integer.parseInt(postIdParam);

try {
    Class.forName("org.mariadb.jdbc.Driver");
    Connection conn = travelConnection();
    conn.setAutoCommit(false); // 트랜잭션 시작

    // 1. 댓글 먼저 삭제
    PreparedStatement deleteComments = conn.prepareStatement("DELETE FROM comments WHERE post_id = ?");
    deleteComments.setInt(1, postId);
    deleteComments.executeUpdate();
    deleteComments.close();

    // 2. 게시글 삭제
    PreparedStatement deletePost = conn.prepareStatement("DELETE FROM posts WHERE id = ? AND username = ?");
    deletePost.setInt(1, postId);
    deletePost.setString(2, username);
    int result = deletePost.executeUpdate();
    deletePost.close();

    conn.commit(); // 트랜잭션 커밋
    conn.close();

    if (result > 0) {
        response.sendRedirect("board.jsp");
    } else {
        out.println("<p style='color:red;'>삭제 권한이 없거나 게시글이 존재하지 않습니다.</p>");
    }

} catch (Exception e) {
    out.println("<p style='color:red;'>삭제 중 오류가 발생했습니다.<br/>" + "Request processing failed." + "</p>");
}
%>
