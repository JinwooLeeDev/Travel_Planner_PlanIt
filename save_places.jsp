<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page language="java" contentType="text/plain; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, org.json.*" %>
<%
response.setCharacterEncoding("UTF-8");
StringBuilder sb = new StringBuilder();
String line;
while ((line = request.getReader().readLine()) != null) {
    sb.append(line);
}

Connection conn = null;
PreparedStatement ps = null;

try {
    JSONObject data = new JSONObject(sb.toString());
    int scheduleId = data.getInt("scheduleId");
    JSONArray places = data.getJSONArray("places");

    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    String sql = "INSERT INTO schedule_places (schedule_id, day, name, address, memo) VALUES (?, ?, ?, ?, ?)";
    String deleteSql = "DELETE FROM schedule_places WHERE schedule_id = ?";
PreparedStatement deletePs = conn.prepareStatement(deleteSql);
deletePs.setInt(1, scheduleId);
deletePs.executeUpdate();
deletePs.close();

    ps = conn.prepareStatement(sql);

    for (int i = 0; i < places.length(); i++) {
        JSONObject place = places.getJSONObject(i);
        ps.setInt(1, scheduleId);
        ps.setInt(2, place.getInt("day"));
        ps.setString(3, place.getString("name"));
        ps.setString(4, place.getString("address"));
        ps.setString(5, place.getString("memo"));
        ps.addBatch();
    }

    int[] result = ps.executeBatch();
    out.print("저장된 장소 수: " + result.length);

} catch (Exception e) {
    out.print("ERROR: " + "Request processing failed.");
} finally {
    if (ps != null) try { ps.close(); } catch(Exception e) {}
    if (conn != null) try { conn.close(); } catch(Exception e) {}
}
%>
