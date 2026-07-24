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

String q = "select * from Bank where accno=" + accno1 + "";

ResultSet rs = st.executeQuery(q);

out.println("<html><body bgcolor=\"#D1FAE5\"><center><h4>");
out.println("<font face=\"Kristen ITC\" color =\"#065F46\">");
out.println("Employee Record !!");
out.println("<p>");

out.println("<table border=\"1\">");
out.println("<tr><td>");
out.println("Account No."+"<"+"</td><td>"+"Customer Name"+"<"+"</td><td>"+ "Account Type"+"<"+"</td><td>"+ "Branch"+"<"+"</td><td>"+ "Balance"+"</td><td>"+ "Mobile No");
out.println("</td></tr>");

while(rs.next())
{
int accno2=rs.getInt(1);
String cname1=rs.getString(2);
String acctype1=rs.getString(3);
String branch1=rs.getString(4);
int balance1=rs.getInt(5);
int mobile1=rs.getInt(6);
out.println("<tr><td>");
out.println(accno2+"</td><td>"+cname1+"</td><td>"+acctype1+"</td><td>"+branch1+"</td><td>"+balance1+"</td><td>"+mobile1);
out.println("</td></tr>");
}
out.println("</table></h4></center>");
out.println("</body></html>");

 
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
