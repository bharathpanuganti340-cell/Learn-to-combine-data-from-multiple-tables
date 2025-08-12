----CREATING MULTIPLE TABLES AND JOIN THE TABLES
CREATE TABLE USERS
(
     userID INT PRIMARY KEY,
     username VARCHAR(255) NOT NULL,
     email VARCHAR(255) UNIQUE NOT NULL,
     shipping_address TEXT,
     billing_address TEXT
  )

CREATE TABLE ORDERS
(
    orderID INT PRIMARY KEY,
	userID INT NOT NULL,
	order_date DATETIME NOT NULL,
	total_amount DECIMAL(10,2) NOT NULL,
	order_status VARCHAR(100) NOT NULL,
	
	FOREIGN KEY(userID) REFERENCES USERS(userID)
	)


----NOW JOIN THE TABLES USING SQL JOINS

SELECT username,total_amount,order_status
FROM USERS U
JOIN ORDERS O
ON U.userID = O.userID

----INNER JOIN---
SELECT username,email,total_amount,order_status
FROM USERS U
INNER JOIN ORDERS O
ON U.userID = O.userID

----LEFT JOIN----
SELECT orderID,order_status,billing_address,shipping_address
FROM USERS U
LEFT JOIN ORDERS O
ON U.userID = O.userID

----RIGHT JOIN----
SELECT orderID,username,total_amount,order_status
FROM USERS U
INNER JOIN ORDERS O
ON U.userID = O.userID

----FULL JOIN----
SELECT username,email,total_amount,order_status
FROM USERS U
FULL JOIN ORDERS O
ON U.userID = O.userID


