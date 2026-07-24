<%@ page language="java" import="java.sql.*"%>
<html>
<body>
<center>
<%

try {
int accno1 = Integer.parseInt(request.getParameter("accno"));

Class.forName("sun.jdbc.odbc.JdbcOdbcDriver");
Connection con = DriverManager.getConnection("jdbc:odbc:Bank");
Statement st = con.createStatement();

String q = "delete from Bank where accno=" + accno1 + "";

int x =st.executeUpdate(q);

out.println("<html><body bgcolor=\"#D1FAE5\"><center><h4>");
out.println("<font face=\"Kristen ITC\" color =\"#065F46\">");
out.println("Recorded is Deleted From Database Successfully !!");
out.println("</font></h4></center></body></html>");
 
st.close();
con.close();
}
catch(Exception e) {
out.println("<html><body bgcolor=\"#FEE2E2\"><center><h4>");
out.println("<font color=\"#991B1B\">DB Error :"+e+"</font>");
out.println("</font></h4></center></body></html>");
}
%>
</center>
</body>
</html>
