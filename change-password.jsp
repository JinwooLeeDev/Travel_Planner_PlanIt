<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*, java.security.MessageDigest" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%!
// ✅ 선언부에서 해싱 함수 정의
public String hash(String input) throws Exception {
    MessageDigest md = MessageDigest.getInstance("SHA-256");
    md.update(input.getBytes("UTF-8"));
    byte[] digest = md.digest();
    StringBuilder sb = new StringBuilder();
    for (byte b : digest) {
        sb.append(String.format("%02x", b));
    }
    return sb.toString();
}
%>

<%
request.setCharacterEncoding("UTF-8");

String username = (String) session.getAttribute("username");
String currentPw = request.getParameter("currentPw");
String newPw = request.getParameter("newPw");

if (username == null) {
    response.sendRedirect("/login.jsp");
    return;
}

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    String hashedCurrentPw = hash(currentPw);
    String hashedNewPw = hash(newPw);

    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    // 1. 현재 비밀번호 확인
    String checkSql = "SELECT * FROM register WHERE username = ? AND password = ?";
    pstmt = conn.prepareStatement(checkSql);
    pstmt.setString(1, username);
    pstmt.setString(2, hashedCurrentPw);
    rs = pstmt.executeQuery();

    if (rs.next()) {
        // 2. 비밀번호 일치하면 업데이트
        rs.close();
        pstmt.close();

        String updateSql = "UPDATE register SET password = ? WHERE username = ?";
        pstmt = conn.prepareStatement(updateSql);
        pstmt.setString(1, hashedNewPw);
        pstmt.setString(2, username);

        int result = pstmt.executeUpdate();
        if (result > 0) {
            out.println("<script>alert('비밀번호가 성공적으로 변경되었습니다.'); location.href='/profile.jsp';</script>");
        } else {
            out.println("<script>alert('비밀번호 변경에 실패했습니다.'); history.back();</script>");
        }

    } else {
        // 비밀번호 불일치
        out.println("<script>alert('잘못된 비밀번호입니다.'); history.back();</script>");
    }

} catch (Exception e) {
    e.printStackTrace();
    out.println("<script>alert('서버 오류가 발생했습니다.'); history.back();</script>");
} finally {
    if (rs != null) try { rs.close(); } catch (Exception e) {}
    if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
    if (conn != null) try { conn.close(); } catch (Exception e) {}
}
%>
