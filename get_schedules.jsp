<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*, org.json.*" %>
<%
response.setContentType("application/json; charset=UTF-8");
String username = (String) session.getAttribute("username");

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;
JSONArray result = new JSONArray();

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();
    String sql = "SELECT * FROM schedules WHERE username = ?";
    ps = conn.prepareStatement(sql);
    ps.setString(1, username);
    rs = ps.executeQuery();

    while (rs.next()) {
        JSONObject obj = new JSONObject();
        obj.put("schedule_id", rs.getInt("id"));
        obj.put("name", rs.getString("name"));
        obj.put("start_date", rs.getDate("start_date"));
        obj.put("end_date", rs.getDate("end_date"));
        obj.put("tags", rs.getString("tags"));
        result.put(obj);
    }

    out.print(result.toString());
} catch (Exception e) {
    out.print("[]");
} finally {
    if (rs != null) try { rs.close(); } catch (Exception e) {}
    if (ps != null) try { ps.close(); } catch (Exception e) {}
    if (conn != null) try { conn.close(); } catch (Exception e) {}
}
%>
