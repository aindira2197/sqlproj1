CREATE TABLE students (
    id INT,
    name VARCHAR(50)
);

CREATE TABLE grades (
    id INT,
    student_id INT,
    grade INT
);

INSERT INTO students VALUES
(1,'Ali'), (2,'Vali'), (3,'Sami');

INSERT INTO grades VALUES
(1,1,90),(2,1,85),(3,2,70),(4,2,60),(5,3,95);

SELECT s.name, AVG(g.grade) AS avg_grade
FROM students s
INNER JOIN grades g ON s.id = g.student_id
GROUP BY s.name
HAVING AVG(g.grade) > 80;
