<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%
String username = (String) session.getAttribute("username");
String scheduleIdParam = request.getParameter("scheduleId");

if (username == null || scheduleIdParam == null) {
    response.setStatus(401); // 인증 실패
    return;
}

int scheduleId = Integer.parseInt(scheduleIdParam);

try {
    Class.forName("org.mariadb.jdbc.Driver");
    Connection conn = travelConnection();
    conn.setAutoCommit(false);

    // 장소 먼저 삭제
    PreparedStatement delPlaces = conn.prepareStatement("DELETE FROM schedule_places WHERE schedule_id = ?");
    delPlaces.setInt(1, scheduleId);
    delPlaces.executeUpdate();
    delPlaces.close();

    // 일정 삭제 (필요시 username 조건 추가 가능)
    PreparedStatement delSchedule = conn.prepareStatement("DELETE FROM schedules WHERE id = ?");
    delSchedule.setInt(1, scheduleId);
    delSchedule.executeUpdate();
    delSchedule.close();

    conn.commit();
    conn.close();
    response.setStatus(200);

} catch (Exception e) {
    response.setStatus(500);
    out.println("삭제 실패: " + "Request processing failed.");
}
%>
