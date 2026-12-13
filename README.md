# 🛒 ShopEasy – E-Commerce Database Management System

**ShopEasy** is a MySQL-based E-Commerce Database Management System designed to manage essential online shopping operations, including customers, products, categories, orders, payments, reviews, inventory, and product price history.

This project demonstrates practical implementation of relational database design, SQL queries, stored procedures, functions, triggers, transactions, security, and query optimization.

---

## 📌 Project Overview

ShopEasy provides a structured database solution for managing e-commerce operations efficiently.

The database maintains relationships between customers, products, orders, payments, and other entities while ensuring data consistency and integrity.

### 🎯 Problem Statement

E-commerce platforms manage large amounts of interconnected data. Without proper database management, businesses may face challenges such as:

- Customer and product data inconsistency.
- Inefficient order processing.
- Difficulty tracking inventory.
- Payment status management.
- Maintaining product price history.
- Generating accurate sales reports.

**Solution:** ShopEasy uses a relational database architecture with SQL-based operations to organize, manage, and analyze e-commerce data.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| MySQL 8.0 | Database Management |
| SQL | Database Operations |
| Python | Database Integration Queries |
| Stored Procedures | Order Processing |
| Functions | Customer Spending Calculations |
| Triggers | Inventory and Price History Management |
| Views | Order Summary |
| Indexing | Query Performance Optimization |

---

## 🗄️ Database Architecture

The project consists of **8 main relational tables**:

| Table Name | Description |
|---|---|
| `customers` | Stores customer information |
| `categories` | Maintains product categories |
| `products` | Stores product details, prices, discounts, and stock |
| `orders` | Maintains customer orders |
| `order_items` | Stores individual products in each order |
| `payments` | Tracks payment methods and statuses |
| `reviews` | Stores customer product reviews |
| `price_history` | Tracks product price changes |

## 📊 Entity Relationship Diagram

The following ER Diagram illustrates the database structure of ShopEasy, including tables, attributes, primary keys, foreign keys, and relationships between entities.

<p align="center">
  <img src="er_diagram.png" alt="ShopEasy Entity Relationship Diagram" width="100%">
</p>

## ⚙️ Key Features

### 1. Customer Management
- Store customer information.
- Maintain unique email and phone numbers.
- Retrieve customer order history.

### 2. Product Management
- Manage product details and categories.
- Track product prices and discounts.
- Monitor available stock quantities.

### 3. Order Management
- Create and manage customer orders.
- Maintain order items and purchase prices.
- Track Pending, Shipped, Delivered, and Cancelled statuses.

### 4. Inventory Management
- Automatically update stock quantities using triggers.
- Prevent orders when available stock is insufficient.
- Maintain stock consistency during order processing.

### 5. Payment Management
- Support UPI, Card, NetBanking, and Cash on Delivery.
- Track Pending, Success, Failed, and Refunded payment statuses.
- Implement transaction-based checkout.

### 6. Product Reviews
- Store customer ratings and comments.
- Maintain ratings between 1 and 5.
- Generate average product ratings.

### 7. Price History
- Track changes in product prices.
- Automatically record old and new prices using triggers.

---

## 🚀 Advanced SQL Concepts Implemented

- **Joins:** INNER JOIN, LEFT JOIN.
- **Subqueries:** Nested and correlated queries.
- **CTEs:** Common Table Expressions.
- **Aggregate Functions:** COUNT, SUM, AVG, MAX.
- **Stored Procedures:** `place_order`, `checkout_with_payment`.
- **Functions:** `get_customer_total`.
- **Triggers:** `trg_reduce_stock`, `trg_price_log`.
- **Views:** `order_summary`.
- **Transactions:** COMMIT, ROLLBACK.
- **Indexing:** Product name and customer order indexes.
- **Query Optimization:** EXPLAIN.
- **Security:** Database users, privileges, and parameterized queries.

---

## 🔄 How It Works

1. Customer information is stored in the `customers` table.
2. Products are organized using categories.
3. Customers place orders for available products.
4. The `place_order` procedure validates stock and processes orders within a transaction.
5. The inventory trigger updates stock when order items are inserted.
6. Payment information is recorded in the `payments` table.
7. Product price changes are tracked in `price_history`.
8. SQL queries generate sales, revenue, customer, and product reports.

---

## 📂 Project Structure

```text
ShopEasy/
│
├── er_diagram.png
│
├── ShopEasy_Database with Table.sql
│
├── Insertion_objects.sql
│
├── ShopEasy_Queries.sql
│
├── Object_Queries.sql
│
├── Security_Queries.sql
│
├── python_queries.sql
│
├── report.md
│
└── ShopEasy Tables with Schema/
    ├── shopeasy_categories.sql
    ├── shopeasy_customers.sql
    ├── shopeasy_orders.sql
    ├── shopeasy_order_items.sql
    ├── shopeasy_payments.sql
    ├── shopeasy_price_history.sql
    ├── shopeasy_products.sql
    ├── shopeasy_reviews.sql
    └── shopeasy_routines.sql
```

---

## 💻 Installation & Setup

### Prerequisites

- MySQL Server 8.0
- MySQL Workbench or MySQL Command Line Client
- Python (for future/application-level database integration)

### Step 1: Clone the Repository

```bash
git clone <your-repository-url>
```

### Step 2: Navigate to the Project

```bash
cd ShopEasy
```

### Step 3: Create the Database and Tables

Execute:

```bash
mysql -u root -p < "ShopEasy_Database with Table.sql"
```

### Step 4: Insert Sample Data

```bash
mysql -u root -p < Insertion_objects.sql
```

### Step 5: Create Database Objects

```bash
mysql -u root -p < Object_Queries.sql
```

**Note:** `Object_Queries.sql` contains DROP statements at the end. Comment out those cleanup statements if you want the created triggers, procedures, and functions to remain available after execution.

### Step 6: Execute SQL Queries

```bash
mysql -u root -p < ShopEasy_Queries.sql
```

### Step 7: Configure Security

Review and execute:

```bash
mysql -u root -p < Security_Queries.sql
```

Replace the example passwords in the security script with secure credentials before execution.

### Step 8: Execute Python Integration Queries

Review and execute the queries in:

```text
python_queries.sql
```

These demonstrate database operations and prepared statements intended for application-level integration.

---

## 📈 Business Analytics & SQL Queries

ShopEasy includes analytical queries to retrieve:

- Total number of customers and products.
- Top five expensive products.
- Low-stock product identification.
- Category-wise sales.
- Monthly revenue.
- Customer purchase history.
- Best-selling products.
- Average product ratings.
- Customer spending analysis.
- Products that have never been ordered.

---

## 🔐 Database Security

Security-related implementations include:

- Separate administrative and application database users.
- Table-level privileges.
- Restricted database permissions.
- Parameterized query examples.
- Password hashing recommendations.
- Protection against SQL injection.

---

## 🌍 Real-World Applications

The database concepts implemented in ShopEasy can be applied to:

- Online shopping platforms.
- Inventory management systems.
- Order processing applications.
- Payment management systems.
- Product catalog management.
- Customer purchase analytics.
- Sales and revenue reporting.

---

## 📚 Key Learnings

Through this project, I gained practical knowledge of:

- Relational database architecture.
- Database normalization and relationships.
- Complex SQL query writing.
- Stored Procedures, Functions, and Triggers.
- Transaction management and ACID properties.
- Database security and access control.
- Indexing and query optimization.
- Real-world e-commerce database workflows.

---

## 🔮 Future Enhancements

- Develop a web-based frontend using React.
- Build REST APIs using Python and Django.
- Integrate a payment gateway.
- Implement customer authentication.
- Develop an order tracking dashboard.
- Create interactive sales analytics dashboards.

---

## 👨‍💻 Author

**Karthikeyan S**

Full Stack Developer | Python | SQL | ML 

---

⭐ If you find this project useful, consider giving this repository a star!

**Project:** ShopEasy – E-Commerce Database Management System

**Technologies:** MySQL | SQL | Python
