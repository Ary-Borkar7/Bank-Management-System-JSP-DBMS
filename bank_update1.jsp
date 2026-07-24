<%@ page language="java" import="java.sql.*"%>
<html>
<body>
<center>
<%

try {
int accno1 = Integer.parseInt(request.getParameter("accno"));
String cname1 = request.getParameter("cname");
String acctype1 = request.getParameter("acctype");
String branch1 = request.getParameter("branch");
int balance1 = Integer.parseInt(request.getParameter("balance"));
int mobile1 = Integer.parseInt(request.getParameter("mobile"));

Class.forName("sun.jdbc.odbc.JdbcOdbcDriver");
Connection con = DriverManager.getConnection("jdbc:odbc:Bank");
Statement st = con.createStatement();

String q = "update Bank set cname='"+cname1+"',acctype='"+acctype1+"',branch='"+branch1+"',balance="+balance1+",mobile="+mobile1+" where accno="+accno1+" ";

int x =st.executeUpdate(q);

out.println("<html><body bgcolor=\"#F0F4F8\"><center><h4>");
out.println("<font face=\"Kristen ITC\" color =\"#2563EB\">");
out.println("Data is Updated Into Database Successfully !!");
out.println("</font></h4></center></body></html>");
 
st.close();
con.close();
}
catch(Exception e) {
out.println("<html><body bgcolor=\"#FFF5F5\"><center><h4>");
out.println("<font color=\"#B91C1C\">DB Error :"+e+"</font>");
out.println("</font></h4></center></body></html>");
}
%>
</center>
</body>
</html>
