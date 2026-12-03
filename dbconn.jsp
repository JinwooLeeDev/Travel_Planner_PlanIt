<%@ include file="/WEB-INF/jspf/config.jspf" %>
<%@ page import="java.sql.*" %>
<%
Connection conn = null;

try {
    Class.forName("org.mariadb.jdbc.Driver");
    conn = travelConnection();
} catch(Exception e) {
    out.println("DB 연결 실패: " + "Request processing failed.");
}
%>
