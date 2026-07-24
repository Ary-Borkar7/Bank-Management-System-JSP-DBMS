<html>
<head>
<title>Bank DBMS</title>
</head>
<body bgcolor="#F3F4F6">
<center>
<form action="bank_insert1.jsp" method="post">
<br>
<h2><font face="Arial" color="#1E3A8A">Bank Database Management System</font></h2>

<font face="arial" color="blue" size="+1">Account No</font>
<br>
<input type="text" name="accno">
<p>

<font face="arial" color="blue" size="+1">Customer Name</font>
<br>
<input type="text" name="cname">
<p>

<font color="#2563EB" face="arial">Account Type</font>
<br>
<select name="acctype">
<option align="center">Savings Account</option>
<option align="center">Current Account</option>
<option align="center">Fixed Deposit</option>
<option align="center">Salary Account</option>
<option align="center">Loan Account</option>
</select>
<p>

<font color="#2563EB" face="arial">Branch</font>
<br>
<select name="branch">
<option align="center">SBI Main Branch</option>
<option align="center">SBI City Branch</option>
<option align="center">SBI Rural Branch</option>
<option align="center">SBI Corporate Branch</option>
</select>
<p>

<font face="arial" color="#2563EB" size="+1">Balance</font>
<br>
<input type="text" name="balance">
<p>

<font face="arial" color="#2563EB" size="+1">Mobile No</font>
<br>
<input type="text" name="mobile">
<p>

<input type="submit" value="Insert" style="background-color:#2563EB; color:white; border:none; padding:8px 20px; border-radius:5px;">
<input type="reset" value="Reset" style="background-color:#94A3B8; color:white; border:none; padding:8px 20px; border-radius:5px;">
</form>
</center>
</body>
</html>