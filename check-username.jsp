<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8");

String username = request.getParameter("username");
String result = "taken";

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    // ⭐ COUNT(*)로 변경
    String sql = "SELECT COUNT(*) FROM register WHERE username = ?";
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, username);
    rs = pstmt.executeQuery();

    if (rs.next()) {
        int count = rs.getInt(1);
        if (count == 0) {
            result = "available"; // 사용 가능
        }
    }

} catch(Exception e) {
    result = "error"; 
} finally {
    if (rs != null) try { rs.close(); } catch(Exception e) {}
    if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
    if (conn != null) try { conn.close(); } catch(Exception e) {}
}

out.print(result);
%>
