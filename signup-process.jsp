<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*, java.security.MessageDigest" %>
<%
request.setCharacterEncoding("UTF-8");

String name = request.getParameter("name");
String username = request.getParameter("username");
String password = request.getParameter("password");
String phone = request.getParameter("phone");

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    // 비밀번호 해싱
    MessageDigest md = MessageDigest.getInstance("SHA-256");
    md.update(password.getBytes("UTF-8"));
    byte[] digest = md.digest();
    StringBuilder sb = new StringBuilder();
    for (byte b : digest) {
        sb.append(String.format("%02x", b));
    }
    String hashedPassword = sb.toString();

    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    // 아이디 중복 확인
    String checkSql = "SELECT username FROM register WHERE username = ?";
    pstmt = conn.prepareStatement(checkSql);
    pstmt.setString(1, username);
    rs = pstmt.executeQuery();

    if (rs.next()) {
%>
    <script>
      alert('이미 사용 중인 아이디입니다.');
      history.back();
    </script>
<%
    } else {
        rs.close(); pstmt.close();

        String insertSql = "INSERT INTO register (user, username, password, phone) VALUES (?, ?, ?, ?)";
        pstmt = conn.prepareStatement(insertSql);
        pstmt.setString(1, name);
        pstmt.setString(2, username);
        pstmt.setString(3, hashedPassword);
        pstmt.setString(4, phone);

        int result = pstmt.executeUpdate();

        if (result > 0) {
%>
    <script>
      alert('회원가입이 완료되었습니다!');
      location.href = '/index.jsp';
    </script>
<%
        } else {
%>
    <script>
      alert('회원가입에 실패했습니다.');
      history.back();
    </script>
<%
        }
    }
} catch (Exception e) {
%>
    <script>
      alert('오류 발생: <%= "Request processing failed." %>');
      history.back();
    </script>
<%
} finally {
    if (rs != null) try { rs.close(); } catch (Exception e) {}
    if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
    if (conn != null) try { conn.close(); } catch (Exception e) {}
}
%>
