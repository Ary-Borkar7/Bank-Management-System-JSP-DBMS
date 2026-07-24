<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"> <!-- important for emojis -->
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bank Management System</title>
<style>
    body {
        margin: 0;
        font-family: "Segoe UI", Arial, sans-serif;
        background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
        color: white;
        text-align: center;
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .container {
        background: rgba(255,255,255,0.12);
        padding: 40px 30px;
        border-radius: 20px;
        backdrop-filter: blur(12px);
        box-shadow: 0 8px 30px rgba(0,0,0,0.3);
        width: 90%;
        max-width: 520px;
    }
    h2 {
        font-size: 30px;
        margin-bottom: 10px;
    }
    p.subtitle {
        margin-bottom: 25px;
        opacity: 0.9;
    }
    .btn {
        display: block;
        background: rgba(255,255,255,0.15);
        color: white;
        text-decoration: none;
        padding: 14px;
        margin: 12px 0;
        border-radius: 12px;
        font-size: 18px;
        font-weight: 600;
        transition: 0.3s;
    }
    .btn:hover {
        background: rgba(255,255,255,0.3);
        transform: translateY(-3px);
    }
</style>
</head>
<body>
    <div class="container">
        <h2>🏦 Bank Management System</h2>
        <p class="subtitle">Welcome! Choose an option below</p>
        
        <a class="btn" href="bank_insert.jsp">➕ Add New Account</a>
        <a class="btn" href="bank_update.jsp">✏️ Update Account</a>
        <a class="btn" href="bank_delete.jsp">🗑️ Delete Account</a>
        <a class="btn" href="bank_search.jsp">🔍 Search Account</a>
        <a class="btn" href="bank_display.jsp">📋 Display All Accounts</a>
		<a class="btn" href="bank_deposit.jsp">💰 Deposit Amount</a>
		<a class="btn" href="bank_withdraw.jsp">💵 Withdraw Amount</a>
		<a class="btn" href="bank_transfer.jsp">💸 Transfer Amount</a>
        <a class="btn" href="bank_exit.jsp">🚪 Exit</a>
    </div>
</body>
</html>

