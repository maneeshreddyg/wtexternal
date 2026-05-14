CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);

-- Insert some dummy data
INSERT INTO employees (name, email, department, salary) VALUES 
('Alice Smith', 'alice@example.com', 'Engineering', 75000.00),
('Bob Johnson', 'bob@example.com', 'HR', 60000.00),
('Charlie Brown', 'charlie@example.com', 'Marketing', 65000.00);
