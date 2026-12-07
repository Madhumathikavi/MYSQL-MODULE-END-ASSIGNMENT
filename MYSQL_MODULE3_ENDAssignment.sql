CREATE DATABASE learningplatform;
USE learningplatform;

CREATE TABLE learners(
learner_id INT PRIMARY KEY,
full_name varchar(50),
Country varchar(30));

CREATE TABLE courses(
course_id INT PRIMARY KEY,
course_name varchar(60),
category varchar(50),
unit_price DECIMAL(10,2));

CREATE TABLE purchases(
purchase_id INT PRIMARY KEY,
learner_id INT,
course_id INT,
Quantity INT,
purchase_date DATE,
FOREIGN KEY (learner_id) REFERENCES learners(learner_id),
FOREIGN KEY (course_id) REFERENCES courses(course_id));

INSERT INTO learners(learner_id,full_name,Country) VALUES
(1, 'Arun Kumar', 'India'),
(2, 'Priya Sharma', 'India'),
(3, 'John Smith', 'USA'),
(4, 'David Lee', 'Singapore'),
(5, 'Sarah Wilson', 'UK');

SELECT * FROM learners;

INSERT INTO courses(course_id,course_name,category,unit_price) VALUES
(101, 'Python Programming', 'Programming', 2500.00),
(102, 'SQL', 'Database', 1800.00),
(103, 'Power BI', 'Data Analytics', 3000.00),
(104, 'Excel', 'Data Analytics', 1500.00),
(105, 'Web Development', 'Programming', 3500.00);

SELECT * FROM courses;

INSERT INTO purchases(purchase_id,learner_id,course_id,Quantity,purchase_date) VALUES
(1, 1, 101, 1, '2026-11-01'),
(2, 1, 102, 2, '2026-11-03'),
(3, 2, 103, 1, '2026-11-05'),
(4, 2, 104, 2, '2026-11-07'),
(5, 3, 101, 1, '2026-11-10'),
(6, 3, 103, 1, '2026-11-12'),
(7, 4, 102, 1, '2026-11-15'),
(8, 5, 104, 1, '2026-11-18');

SELECT * FROM purchases;

SELECT l.learner_id,l.full_name AS Learner_name,c.course_name,c.category,p.Quantity,FORMAT(c.unit_price * p.Quantity,2) AS total_amount,p.purchase_date FROM learners l
INNER JOIN purchases p 
ON l.learner_id = p.learner_id
INNER JOIN courses c 
ON p.course_id = c.course_id
ORDER BY p.purchase_date DESC;

SELECT l.learner_id,l.full_name AS Learner_name,c.course_name,c.category,p.Quantity,FORMAT(c.unit_price * p.Quantity,2) AS total_amount,p.purchase_date FROM learners l
LEFT JOIN purchases p 
ON l.learner_id = p.learner_id
LEFT JOIN courses c 
ON p.course_id = c.course_id
ORDER BY l.learner_id;

SELECT l.learner_id,l.full_name AS Learner_name,c.course_id,c.course_name,c.category,p.Quantity,FORMAT(c.unit_price * p.Quantity,2) AS total_amount,p.purchase_date FROM learners l
RIGHT JOIN purchases p 
ON l.learner_id = p.learner_id
RIGHT JOIN courses c 
ON p.course_id = c.course_id
ORDER BY c.course_id;

SELECT l.learner_id,l.full_name AS Learner_name,l.Country,FORMAT(COALESCE(SUM(c.unit_price * p.Quantity),0),2) AS total_spent FROM learners l
LEFT JOIN purchases p 
ON l.learner_id = p.learner_id
LEFT JOIN courses c 
ON p.course_id = c.course_id
GROUP BY l.learner_id,Learner_name,l.Country
ORDER BY total_spent DESC;

SELECT c.course_id,c.course_name,SUM(p.Quantity) AS total_quantity_sold FROM courses c 
INNER JOIN purchases p 
ON c.course_id = p.course_id
GROUP BY c.course_id,c.course_name
ORDER BY total_quantity_sold DESC
LIMIT 3;

USE learningplatform;

SELECT c.category,FORMAT(COALESCE(SUM(p.Quantity * c.unit_price),0),2) AS total_revenue, COUNT(DISTINCT p.learner_id) AS Number_of_unique_learners FROM courses c 
LEFT JOIN purchases p 
ON c.course_id = p.course_id
GROUP BY c.category;

SELECT l.learner_id,l.full_name AS Learner_name,COUNT(DISTINCT c.category) AS category_count FROM learners l
LEFT JOIN purchases p 
ON l.learner_id = p.learner_id
LEFT JOIN courses c 
ON p.course_id = c.course_id
GROUP BY l.learner_id,Learner_name
HAVING category_count >1;

SELECT c.course_id,c.course_name,p.purchase_id,p.purchase_date FROM courses c 
LEFT JOIN purchases p 
ON c.course_id = p.course_id
WHERE p.purchase_id IS NULL;
