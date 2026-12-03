<%@ page import="java.sql.*, java.util.*, java.io.BufferedReader, org.json.*" %>
<%@ include file="dbconn.jsp" %>
<%
request.setCharacterEncoding("UTF-8");

Integer userId = (Integer) session.getAttribute("userId");
if (userId == null) {
    response.setStatus(403); // 인증 오류
    out.print("로그인이 필요합니다.");
    return;
}

StringBuilder jsonBuffer = new StringBuilder();
String line;
BufferedReader reader = request.getReader();
while ((line = reader.readLine()) != null) {
    jsonBuffer.append(line);
}

try {
    JSONObject json = new JSONObject(jsonBuffer.toString());
    JSONArray schedule = json.getJSONArray("schedule");

    // 기존 일정 삭제
    PreparedStatement deleteStmt = conn.prepareStatement("DELETE FROM trip_schedule WHERE user_id = ?");
    deleteStmt.setInt(1, userId);
    deleteStmt.executeUpdate();
    deleteStmt.close();

    // 새 일정 저장
    PreparedStatement insertStmt = conn.prepareStatement(
        "INSERT INTO trip_schedule (user_id, trip_date, place_name, place_order) VALUES (?, ?, ?, ?)"
    );

    for (int i = 0; i < schedule.length(); i++) {
        JSONObject item = schedule.getJSONObject(i);
        insertStmt.setInt(1, userId);
        insertStmt.setString(2, item.getString("date"));
        insertStmt.setString(3, item.getString("place"));
        insertStmt.setInt(4, item.optInt("order", 0)); // 순서 저장
        insertStmt.addBatch();
    }

    insertStmt.executeBatch();
    insertStmt.close();

    out.print("일정이 저장되었습니다.");

} catch (Exception e) {
    response.setStatus(500);
    out.print("오류 발생: " + "Request processing failed.");
}
%>
