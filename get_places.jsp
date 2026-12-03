<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page language="java" contentType="application/json; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, org.json.*" %>
<%
response.setContentType("application/json; charset=UTF-8");
request.setCharacterEncoding("UTF-8");

String sid = request.getParameter("scheduleId");
if (sid == null) {
    out.print("[]");
    return;
}

int scheduleId = Integer.parseInt(sid);
Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;
JSONArray result = new JSONArray();

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    String sql = "SELECT day, name, address, memo FROM schedule_places WHERE schedule_id = ? ORDER BY day ASC";
    ps = conn.prepareStatement(sql);
    ps.setInt(1, scheduleId);
    rs = ps.executeQuery();

    while (rs.next()) {
        JSONObject obj = new JSONObject();

        obj.put("day", rs.getInt("day"));
        obj.put("place_name", rs.getString("name") != null ? rs.getString("name").trim() : "");
        obj.put("place_address", rs.getString("address") != null ? rs.getString("address").trim() : "");
        obj.put("place_memo", rs.getString("memo") != null ? rs.getString("memo").trim() : "");

        result.put(obj);
    }

    out.write(result.toString());

} catch (Exception e) {
    e.printStackTrace();
    out.print("[]");
} finally {
    if (rs != null) try { rs.close(); } catch (Exception e) {}
    if (ps != null) try { ps.close(); } catch (Exception e) {}
    if (conn != null) try { conn.close(); } catch (Exception e) {}
}
%>
