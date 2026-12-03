<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*, org.json.*" %>
<%
response.setContentType("application/json; charset=UTF-8");
String scheduleId = request.getParameter("scheduleId");

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;
JSONArray result = new JSONArray();

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();
    String sql = "SELECT * FROM schedule_places WHERE schedule_id = ?";
    ps = conn.prepareStatement(sql);
    ps.setInt(1, Integer.parseInt(scheduleId));
    rs = ps.executeQuery();

    while (rs.next()) {
        JSONObject obj = new JSONObject();
        obj.put("day", rs.getInt("day"));
        obj.put("name", rs.getString("name"));
        obj.put("address", rs.getString("address"));
        obj.put("memo", rs.getString("memo"));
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
