<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*, org.json.*" %>
<%
request.setCharacterEncoding("UTF-8");

StringBuilder sb = new StringBuilder();
String line;
while ((line = request.getReader().readLine()) != null) {
    sb.append(line);
}

Connection conn = null;
PreparedStatement ps = null;

try {
    JSONObject data = new JSONObject(sb.toString());

    String username = (String) session.getAttribute("username"); // 로그인 사용자 아이디
    String name = data.getString("name");
    String startDate = data.getString("start_date");
    String endDate = data.getString("end_date");
    String tags = data.getString("tags");

    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    String sql = "INSERT INTO schedules (username, name, start_date, end_date, tags) VALUES (?, ?, ?, ?, ?)";
    ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
    ps.setString(1, username);
    ps.setString(2, name);
    ps.setDate(3, Date.valueOf(startDate));
    ps.setDate(4, Date.valueOf(endDate));
    ps.setString(5, tags);

    ps.executeUpdate();

    ResultSet rs = ps.getGeneratedKeys();
    if (rs.next()) {
        out.print(rs.getInt(1)); // schedule_id 반환
    } else {
        out.print("0");
    }

} catch (Exception e) {
    out.print("ERROR: " + "Request processing failed.");
} finally {
    if (ps != null) try { ps.close(); } catch(Exception e) {}
    if (conn != null) try { conn.close(); } catch(Exception e) {}
}
%>
