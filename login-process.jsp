<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*, java.security.MessageDigest" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
request.setCharacterEncoding("UTF-8");

String username = request.getParameter("username");
String password = request.getParameter("password");

// 비밀번호 SHA-256 해싱
MessageDigest md = MessageDigest.getInstance("SHA-256");
md.update(password.getBytes("UTF-8"));
byte[] digest = md.digest();
StringBuilder sb = new StringBuilder();
for (byte b : digest) {
    sb.append(String.format("%02x", b));
}
String hashedPassword = sb.toString();

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    String sql = "SELECT * FROM register WHERE username = ? AND password = ?";
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, username);
    pstmt.setString(2, hashedPassword);

    rs = pstmt.executeQuery();

    if (rs.next()) {
        // ✅ 로그인 성공: 세션에 이름(user), 아이디(username) 저장
        session.setAttribute("userName", rs.getString("user"));  // DB 컬럼명이 "user"
        session.setAttribute("username", rs.getString("username"));
        response.sendRedirect("/"); // 메인페이지 이동
    } else {
        // 로그인 실패
        out.println("<script>alert('로그인에 실패했습니다. 아이디 또는 비밀번호를 확인해주세요.'); history.back();</script>");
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
