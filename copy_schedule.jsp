<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*, java.time.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
request.setCharacterEncoding("UTF-8");

String username = (String) session.getAttribute("username");
String originalIdStr = request.getParameter("original_schedule_id");
String newTitle = request.getParameter("new_title");

if (username == null || originalIdStr == null || newTitle == null || newTitle.trim().isEmpty()) {
    response.sendRedirect("board.jsp");
    return;
}

int originalId = Integer.parseInt(originalIdStr);

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();

    // 1. 원본 일정 정보 가져오기
    String sql = "SELECT start_date, end_date, tags FROM schedules WHERE id = ?";
    pstmt = conn.prepareStatement(sql);
    pstmt.setInt(1, originalId);
    rs = pstmt.executeQuery();

    java.sql.Date startDate = null, endDate = null;
    String tags = "";

    if (rs.next()) {
        startDate = rs.getDate("start_date");
        endDate = rs.getDate("end_date");
        tags = rs.getString("tags");
    } else {
        response.sendRedirect("board.jsp");
        return;
    }

    rs.close();
    pstmt.close();

    // 2. 새로운 일정 생성
    sql = "INSERT INTO schedules (username, name, start_date, end_date, tags, created_at) VALUES (?, ?, ?, ?, ?, NOW())";
    pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
    pstmt.setString(1, username);
    pstmt.setString(2, newTitle);
    pstmt.setDate(3, startDate);
    pstmt.setDate(4, endDate);
    pstmt.setString(5, tags);
    pstmt.executeUpdate();

    rs = pstmt.getGeneratedKeys();
    int newScheduleId = -1;
    if (rs.next()) {
        newScheduleId = rs.getInt(1);
    }

    rs.close();
    pstmt.close();

    // 3. 기존 장소 복사
    sql = "INSERT INTO schedule_places (schedule_id, day, name, address, memo) " +
          "SELECT ?, day, name, address, memo FROM schedule_places WHERE schedule_id = ?";
    pstmt = conn.prepareStatement(sql);
    pstmt.setInt(1, newScheduleId);
    pstmt.setInt(2, originalId);
    pstmt.executeUpdate();
    pstmt.close();

    // 4. 완료 후 내 일정 페이지로 이동
    response.sendRedirect("my_plans.jsp");

} catch (Exception e) {
    e.printStackTrace();
    out.println("<p style='color:red;'>일정 복사 중 오류가 발생했습니다: " + "Request processing failed." + "</p>");
} finally {
    if (rs != null) try { rs.close(); } catch (Exception e) {}
    if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
    if (conn != null) try { conn.close(); } catch (Exception e) {}
}
%>
