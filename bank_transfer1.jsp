<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Transfer Result</title>
    <meta charset="UTF-8">
    <style>
        body{
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin:0; padding:0; display:flex; justify-content:center; align-items:center; min-height:100vh;
        }
        .card{
            background:white; width:500px; border-radius:15px; box-shadow:0 10px 30px rgba(0,0,0,0.3);
            padding:30px; text-align:center; animation: slideUp 0.5s ease;
        }
        @keyframes slideUp{ from{transform:translateY(30px); opacity:0;} to{transform:translateY(0); opacity:1;} }
        .icon{font-size:60px; margin-bottom:10px;}
        .success{color:#28a745;}
        .error{color:#dc3545;}
        h2{margin:10px 0 20px; color:#333;}
        .receipt{
            background:#f8f9fa; border-radius:10px; padding:20px; margin:20px 0; text-align:left;
            border-left:5px solid #667eea;
        }
        .transfer-header{
            display:flex; justify-content:space-between; align-items:center; margin-bottom:15px;
        }
        .acc-box{text-align:center;}
        .acc-label{font-size:12px; color:#888; margin:0;}
        .acc-no{font-size:18px; font-weight:bold; margin:0; color:#333;}
        .arrow{font-size:30px;}
        .amount{font-size:28px; font-weight:bold; color:#667eea; text-align:center; margin:10px 0;}
        .balance-box{
            padding:12px; border-radius:8px; margin:10px 0; 
        }
        .debit{background:#ffecec; border-left:4px solid #dc3545;}
        .credit{background:#e8f5e9; border-left:4px solid #28a745;}
        .btn{
            display:inline-block; padding:12px 25px; background:#667eea; color:white; text-decoration:none;
            border-radius:8px; margin-top:15px; transition:0.3s; font-weight:600;
        }
        .btn:hover{background:#764ba2; transform:translateY(-2px);}
        .footer{font-size:12px; color:#999; margin-top:20px;}
        hr{border:none; border-top:1px solid #ddd; margin:15px 0;}
    </style>
</head>
<body>
<div class="card">
<%
try{
    int fromAcc1 = Integer.parseInt(request.getParameter("fromAcc"));
    int toAcc1 = Integer.parseInt(request.getParameter("toAcc"));
    int amt = Integer.parseInt(request.getParameter("amount"));

    Class.forName("sun.jdbc.odbc.JdbcOdbcDriver");
    Connection con = DriverManager.getConnection("jdbc:odbc:Bank");
    
    Statement st1 = con.createStatement(); // for FROM account
    Statement st2 = con.createStatement(); // for TO account
    Statement st3 = con.createStatement(); // for updates

    ResultSet rs1 = st1.executeQuery("select Balance from Bank where accno="+fromAcc1);
    ResultSet rs2 = st2.executeQuery("select Balance from Bank where accno="+toAcc1);

    if(rs1.next() && rs2.next()){
        int fromBalance = rs1.getInt("Balance");
        int toBalance = rs2.getInt("Balance");

        if(fromBalance >= amt){
            int newFromBalance = fromBalance - amt;
            int newToBalance = toBalance + amt;

            int x = st3.executeUpdate("update Bank set Balance="+newFromBalance+" where accno="+fromAcc1);
            int y = st3.executeUpdate("update Bank set Balance="+newToBalance+" where accno="+toAcc1);

            if(x>0 && y>0){
                %>
                <div class="icon success">✅</div>
                <h2 class="success">Transfer Successful!</h2>
                
                <div class="receipt">
                    <div class="transfer-header">
                        <div class="acc-box">
                            <p class="acc-label">SENDER</p>
                            <p class="acc-no">Acc: <%=fromAcc1%></p>
                        </div>
                        <div class="arrow">💸</div>
                        <div class="acc-box">
                            <p class="acc-label">RECEIVER</p>
                            <p class="acc-no">Acc: <%=toAcc1%></p>
                        </div>
                    </div>
                    <hr>
                    <p style="text-align:center; margin:5px 0;"><b>Amount Transferred</b></p>
                    <p class="amount">₹<%=amt%></p>
                    
                    <div class="balance-box debit">
                        <p style="margin:5px 0;"><b>🔻 Sender Account <%=fromAcc1%> Debited</b></p>
                        <p style="margin:5px 0;">Previous Balance: ₹<%=fromBalance%></p>
                        <p style="margin:5px 0; font-weight:bold; font-size:16px;">New Balance: ₹<%=newFromBalance%></p>
                    </div>

                    <div class="balance-box credit">
                        <p style="margin:5px 0;"><b>🔺 Receiver Account <%=toAcc1%> Credited</b></p>
                        <p style="margin:5px 0;">Previous Balance: ₹<%=toBalance%></p>
                        <p style="margin:5px 0; font-weight:bold; font-size:16px;">New Balance: ₹<%=newToBalance%></p>
                    </div>
                    
                    <p style="margin-top:15px;"><b>Date & Time:</b> <%= new java.util.Date() %></p>
                </div>
                <%
            } else {
                %>
                <div class="icon error">❌</div>
                <h2 class="error">Transfer Failed</h2>
                <p>Database error. Please try again.</p>
                <%
            }
        } else {
            %>
            <div class="icon error">⚠️</div>
            <h2 class="error">Insufficient Balance</h2>
            <div class="receipt">
                <p><b>Sender Account:</b> <%=fromAcc1%></p>
                <p><b>Current Balance:</b> ₹<%=fromBalance%></p>
                <p><b>Requested Amount:</b> ₹<%=amt%></p>
            </div>
            <%
        }
    } else {
        %>
        <div class="icon error">❌</div>
        <h2 class="error">Account Not Found</h2>
        <p>One of the account numbers does not exist.</p>
        <%
    }
    
    rs1.close(); 
    rs2.close(); 
    st1.close(); 
    st2.close(); 
    st3.close(); 
    con.close();
}
catch(Exception e){
    %>
    <div class="icon error">💥</div>
    <h2 class="error">Error Occurred</h2>
    <p style="color:#555;"><%=e.getMessage()%></p>
    <%
}
%>
<a href="bank_home.jsp" class="btn">← Back to HOME</a>
<p class="footer">Bank Management System © 2026</p>
</div>
</body>
</html>