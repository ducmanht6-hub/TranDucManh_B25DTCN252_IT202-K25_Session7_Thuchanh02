CREATE TABLE students (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    ClassId VARCHAR(10),
    Score INT
);

INSERT INTO students (ID, Name, ClassId, Score) VALUES
(1, 'Nguyen Van A', 'A1', 8),
(2, 'Tran Thi B', 'A1', 9),
(3, 'Le Van C', 'A2', 5),
(4, 'Pham Thi D', 'A2', 6),
(5, 'Hoang Van E', 'A3', 10);

SELECT Name, Score
FROM students
WHERE Score > (
    SELECT AVG(Score)
    FROM students
);

SELECT ClassId, AVG(Score) AS AverageScore
FROM students
GROUP BY ClassId
HAVING AVG(Score) > (
    SELECT AVG(Score) * 1.2
    FROM students
);