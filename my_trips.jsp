<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page language="java" contentType="application/json; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, org.json.*" %>
<%
String username = (String) session.getAttribute("username");

JSONObject result = new JSONObject();
JSONArray schedules = new JSONArray();

if (username == null) {
    result.put("debug", "세션 username 없음");
    result.put("schedules", schedules);
    out.print(result.toString());
    return;
}

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    // 컬럼명 id로 수정
    String sql = "SELECT id, name, start_date, end_date, tags FROM schedules WHERE username = ?";
    ps = conn.prepareStatement(sql);
    ps.setString(1, username);
    rs = ps.executeQuery();

    while (rs.next()) {
        JSONObject obj = new JSONObject();
        obj.put("id", rs.getInt("id")); // ✅ 이 부분도 id로 수정
        obj.put("name", rs.getString("name"));
        obj.put("start_date", rs.getString("start_date"));
        obj.put("end_date", rs.getString("end_date"));
        obj.put("tags", rs.getString("tags"));
        schedules.put(obj);
    }

    result.put("debug", "세션 username: " + username);
    result.put("schedules", schedules);
    out.print(result.toString());

} catch (Exception e) {
    result.put("debug", "오류: " + "Request processing failed.");
    result.put("schedules", schedules);
    out.print(result.toString());
} finally {
    if (rs != null) try { rs.close(); } catch (Exception e) {}
    if (ps != null) try { ps.close(); } catch (Exception e) {}
    if (conn != null) try { conn.close(); } catch (Exception e) {}
}
%>
