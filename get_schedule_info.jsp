<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*, org.json.*" %>
<%
response.setContentType("application/json; charset=UTF-8");
String id = request.getParameter("scheduleId");

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;
JSONObject result = new JSONObject();

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();
    String sql = "SELECT name, start_date, end_date, tags FROM schedules WHERE id = ?";
    ps = conn.prepareStatement(sql);
    ps.setInt(1, Integer.parseInt(id));
    rs = ps.executeQuery();

    if (rs.next()) {
        result.put("name", rs.getString("name"));
        result.put("start_date", rs.getString("start_date"));
        result.put("end_date", rs.getString("end_date"));
        result.put("tags", rs.getString("tags"));
    }

    out.print(result.toString());
} catch (Exception e) {
    response.setStatus(500);
    out.print("{\"error\": \"" + "Request processing failed." + "\"}");
} finally {
    if (rs != null) try { rs.close(); } catch (Exception e) {}
    if (ps != null) try { ps.close(); } catch (Exception e) {}
    if (conn != null) try { conn.close(); } catch (Exception e) {}
}
%>
