CREATE DATABASE student_portal;

CREATE USER 'studentapp'@'localhost'
IDENTIFIED BY 'REPLACE_WITH_YOUR_OWN_PASSWORD';

GRANT SELECT, INSERT, UPDATE, DELETE
ON student_portal.*
TO 'studentapp'@'localhost';

USE student_portal;

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    course VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO students (name, email, course)
VALUES
('Rahul Sharma', 'rahul@example.com', 'Linux Administration'),
('Priya Patil', 'priya@example.com', 'Cloud Computing'),
('Amit Kumar', 'amit@example.com', 'DevOps');
