<html>
<body>
<center>
<%
String ulogin1 = request.getParameter("ulogin");
String plogin1 = request.getParameter("plogin");

if(ulogin1.equals("SBI") && plogin1.equals("India")) {
response.sendRedirect("bank_home.jsp");
}
else{
out.println("<html><body bgcolor=\"#FFF5F5\"><center><h4>");
out.println("<font face=\"Kristen ITC\" color =\"#B91C1C\">");
out.println("<b>Login Failed Please Try Again :(</b>");
out.println("</font></h4>");
out.println("<a href=\"BankL.jsp\"><font color=\"#2563EB\"><b>Click here to Login Again</b></font></a>");
out.println("</font></h4></center></body></html>");
}
%>
</center>
</body>
</html>