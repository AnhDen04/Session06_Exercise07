CREATE TABLE Department
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Employee
(
    id            SERIAL PRIMARY KEY,
    full_name     VARCHAR(100),
    department_id INT,
    salary        NUMERIC(10, 2)
);

--1. Liệt kê danh sách nhân viên cùng tên phòng ban (INNER JOIN)
SELECT e.full_name AS "Tên nhân viên",
       d.name      AS "Tên phòng ban"
FROM Employee e
         INNER JOIN Department d
                    ON e.department_id = d.id;

--2. Tính lương trung bình của từng phòng ban (GROUP BY và ALIAS)
SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM Department d
         JOIN Employee e ON d.id = e.department_id
GROUP BY d.id, d.name;

--3. Hiển thị các phòng ban có lương trung bình > 10 triệu (HAVING)
SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM Department d
         JOIN Employee e ON d.id = e.department_id
GROUP BY d.id, d.name
HAVING AVG(e.salary) > 10000000;

--4. Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + IS NULL)
SELECT d.name AS "Phòng ban trống"
FROM Department d
         LEFT JOIN Employee e
             ON d.id = e.department_id
WHERE e.id IS NULL;