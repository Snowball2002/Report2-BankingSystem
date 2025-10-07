# MySQL Installation and Setup Guide

## Step 1: MySQL Installation

### Option A: MySQL Community Server (Recommended)
1. **Download MySQL Community Server**
   - Go to: https://dev.mysql.com/downloads/mysql/
   - Select "MySQL Community Server"
   - Choose your operating system (Windows)
   - Download the MSI installer

2. **Install MySQL**
   - Run the downloaded MSI installer
   - Choose "Developer Default" setup type
   - Follow the installation wizard
   - Set root password (remember this!)
   - Complete the installation

### Option B: MySQL Shell (Alternative)
1. **Download MySQL Shell**
   - Go to: https://dev.mysql.com/downloads/shell/
   - Download for Windows
   - Install MySQL Shell

### Option C: XAMPP (Easiest for beginners)
1. **Download XAMPP**
   - Go to: https://www.apachefriends.org/
   - Download XAMPP for Windows
   - Install XAMPP
   - Start MySQL service from XAMPP Control Panel

## Step 2: MySQL Workbench Installation (Recommended GUI)

1. **Download MySQL Workbench**
   - Go to: https://dev.mysql.com/downloads/workbench/
   - Download MySQL Workbench
   - Install the application

## Step 3: Database Setup

### Method 1: Using MySQL Workbench (Recommended)
1. **Open MySQL Workbench**
2. **Connect to MySQL Server**
   - Click on the connection (usually "Local instance MySQL80")
   - Enter your root password
3. **Import sakila-mini-schema.sql**
   - Go to Server → Data Import
   - Select "Import from Disk"
   - Choose "Import from self-contained file"
   - Browse and select `sakila-mini-schema.sql`
   - Click "Start Import"

### Method 2: Using MySQL Command Line
1. **Open Command Prompt or MySQL Shell**
2. **Connect to MySQL**
   ```bash
   mysql -u root -p
   ```
3. **Run the schema file**
   ```bash
   source E:\github\Report2\sakila-mini-schema.sql
   ```

### Method 3: Using MySQL Shell
1. **Open MySQL Shell**
2. **Connect to MySQL**
   ```bash
   \connect root@localhost
   ```
3. **Run the schema file**
   ```bash
   \source E:\github\Report2\sakila-mini-schema.sql
   ```

## Step 4: Verify Installation

### Check if sakila_mini database was created:
```sql
SHOW DATABASES;
```

### Check if tables were created:
```sql
USE sakila_mini;
SHOW TABLES;
```

### Check table contents:
```sql
SELECT * FROM film LIMIT 5;
SELECT * FROM store;
SELECT * FROM staff LIMIT 5;
SELECT * FROM customer LIMIT 5;
SELECT * FROM rental LIMIT 5;
SELECT * FROM payment LIMIT 5;
```

## Step 5: Troubleshooting

### Common Issues:
1. **"MySQL command not found"**
   - Add MySQL to your system PATH
   - Or use full path to mysql.exe

2. **"Access denied for user 'root'"**
   - Check your root password
   - Try: `mysql -u root -p` and enter password

3. **"Can't connect to MySQL server"**
   - Make sure MySQL service is running
   - Check if port 3306 is available

4. **Import errors**
   - Check file path is correct
   - Ensure MySQL has permission to read the file
   - Try running SQL commands manually

### Getting Help:
- MySQL Documentation: https://dev.mysql.com/doc/
- MySQL Community Forums: https://forums.mysql.com/
- Stack Overflow: Search for MySQL-related questions

## Next Steps
Once MySQL is installed and sakila_mini database is imported:
1. Proceed to execute all required SQL queries
2. Create your custom database from Report 1
3. Generate comprehensive documentation
4. Prepare files for Canvas submission
