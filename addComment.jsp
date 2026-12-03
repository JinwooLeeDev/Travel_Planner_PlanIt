<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");

    String userId = (String) session.getAttribute("username"); // username 또는 userId 확인
    int postId = Integer.parseInt(request.getParameter("post_id")); // ✅ 수정됨
    String content = request.getParameter("content");

    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        Class.forName("org.mariadb.jdbc.Driver");
        conn = travelConnection();

        String sql = "INSERT INTO comments (post_id, username, content, created_at) VALUES (?, ?, ?, NOW())";
        pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, postId);
        pstmt.setString(2, userId);
        pstmt.setString(3, content);
        pstmt.executeUpdate();

        response.sendRedirect("post_detail.jsp?id=" + postId); // 작성 후 원래 페이지로 리디렉션
    } catch (Exception e) {
        out.println("<p style='color:red;'>댓글 저장 실패: " + "Request processing failed." + "</p>");
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
%>
