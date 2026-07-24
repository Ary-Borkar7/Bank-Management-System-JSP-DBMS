# Bank-Management-System-JSP-DBMS

# 🏦 Bank Management System - JSP

A simple web-based Bank Management System built using JSP, HTML5, CSS3 and MS Access Database.  
This project performs all basic banking operations like Create Account, Deposit, Withdraw, and Fund Transfer.

## 📸 Screenshots
Add screenshots here later
| Home Page | Transfer Successful |
| --- | --- |
| ![Home](screenshots/menu.png) | ![Transfer](screenshots/transfer_success.png) |

## ✨ Features
- **Create New Account** - Add customer details with initial balance
- **Deposit Amount** - Credit money to an account
- **Withdraw Amount** - Debit money from an account  
- **Fund Transfer** - Transfer money between 2 accounts with proper receipt
- **Search Account** - Find account by account number
- **Display All Accounts** - View all customers in a table
- **Update/Delete Account** - Modify or remove customer records
- **Responsive UI** - Gradient background + receipt style design

## 🛠️ Tech Stack
- **Frontend**: HTML5, CSS3
- **Backend**: JSP, JDBC
- **Database**: MS Access with ODBC Connection
- **Server**: Apache Tomcat 9.0

## ⚙️ How to Run This Project

### 1. Prerequisites
- JDK 8 or above
- Apache Tomcat 9.0
- MS Access
- Notepad++ / Eclipse / NetBeans

### 2. Database Setup
1. Open `Bank.mdb` in MS Access
2. Create a table `Bank` with columns:
   | Column | Type |
   | --- | --- |
   | accno | Number, Primary Key |
   | name | Text |
   | Balance | Number |
3. Go to `Control Panel > Administrative Tools > ODBC Data Sources`
4. Add `System DSN` named `Bank` and select your `Bank.mdb` file

### 3. Deploy Project
1. Copy the `web` folder to `Tomcat/webapps/BankApp`
2. Start Tomcat Server
3. Open browser and go to: `http://localhost:8080/BankApp/index.jsp`

## 📂 Project Structure
