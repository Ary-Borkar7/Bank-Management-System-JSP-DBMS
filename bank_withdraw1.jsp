<%@ page language="java" import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Withdraw Status</title>
<style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: "Segoe UI", Arial, sans-serif; }
    
    body {
        background: linear-gradient(135deg, #1a1a2e, #16213e, #0f3460); /* dark navy gradient */
        color: #fff;
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    
    .card {
        background: rgba(255, 255, 255, 0.08);
        backdrop-filter: blur(15px);
        border-radius: 20px;
        padding: 40px 30px;
        width: 90%;
        max-width: 450px;
        text-align: center;
        box-shadow: 0 8px 32px rgba(0,0,0,0.4);
        border: 1px solid rgba(255,255,255,0.15);
    }
    
    .icon {
        font-size: 60px;
        margin-bottom: 15px;
    }
    
    .success { color: #ff9500; } /* orange for withdraw success */
    .error { color: #ff4d4d; } /* red for error */
    
    h2 {
        font-size: 28px;
        margin-bottom: 10px;
        font-weight: 700;
        letter-spacing: 1px;
    }
    
    .balance {
        font-size: 36px;
        font-weight: bold;
        color: #00d9ff; /* electric blue */
        margin: 20px 0;
    }
    
    .amount {
        font-size: 20px;
        color: #ff9500;
        font-weight: 600;
    }
    
    .btn {
        display: inline-block;
        margin-top: 25px;
        padding: 14px 28px;
        background: linear-gradient(90deg, #ff416c, #ff4b2b); /* red-orange gradient */
        color: white;
        text-decoration: none;
        border-radius: 12px;
        font-weight: 600;
        font-size: 16px;
        transition: 0.3s;
    }
    
    .btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 5px 20px rgba(255,75,43,0.5);
    }
</style>
</head>
<body>

<div class="card">
<%
try{
    int accno1 = Integer.parseInt(request.getParameter("accno"));
    int amt = Integer.parseInt(request.getParameter("amount"));
    
    Class.forName("sun.jdbc.odbc.JdbcOdbcDriver");
    Connection con = DriverManager.getConnection("jdbc:odbc:Bank");
    Statement st = con.createStatement();
    
    ResultSet rs = st.executeQuery("select Balance from Bank where accno="+accno1);
    
    if(rs.next()){
        int currentBalance = rs.getInt("Balance");
        
        if(currentBalance >= amt){ // check sufficient balance
            int newBalance = currentBalance - amt;
            int x = st.executeUpdate("update Bank set Balance="+newBalance+" where accno="+accno1);
            
            if(x>0){
%>
                <div class="icon success">💸</div>
                <h2>Withdraw Successful!</h2>
                <p class="amount">Amount Debited: ₹<%=amt%></p>
                <div class="balance">Remaining Balance: ₹<%=newBalance%></div>
<%
            }
        } else {
%>
            <div class="icon error">⚠️</div>
            <h2>Insufficient Balance!</h2>
            <p>Current Balance: ₹<%=currentBalance%></p>
            <p>You tried to withdraw: ₹<%=amt%></p>
<%
        }
    } else {
%>
        <div class="icon error">❌</div>
        <h2>Account No <%=accno1%> does not exist</h2>
<%
    }
    con.close();
}
catch(Exception e){
%>
    <div class="icon error">⚠️</div>
    <h2>Error: <%=e.getMessage()%></h2>
<%
}
%>
    <a href="bank_home.jsp" class="btn">⬅ Back to Dashboard</a>
</div>

</body>
</html>