<!DOCTYPE html>
<html>
<head>
    <title>Money Transfer</title>
    <style>
        body{font-family:Arial; background:#f4f4f4; display:flex; justify-content:center; align-items:center; height:100vh;}
        .box{background:white; padding:30px; border-radius:10px; box-shadow:0 0 10px #ccc; width:350px;}
        input{width:100%; padding:10px; margin:10px 0; border:1px solid #ccc; border-radius:5px;}
        button{width:100%; padding:10px; background:#28a745; color:white; border:none; border-radius:5px; font-size:16px; cursor:pointer;}
        button:hover{background:#218838;}
        h2{text-align:center; color:#333;}
    </style>
</head>
<body>
    <div class="box">
        <h2>Transfer Money</h2>
        <form action="bank_transfer1.jsp" method="post">
            <label>From Account No:</label>
            <input type="number" name="fromAcc" required>

            <label>To Account No:</label>
            <input type="number" name="toAcc" required>

            <label>Amount:</label>
            <input type="number" name="amount" required>

            <button type="submit">Transfer</button>
        </form>
    </div>
</body>
</html>