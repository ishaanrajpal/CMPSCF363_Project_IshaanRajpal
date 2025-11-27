INSERT INTO student (name, email, major) VALUES 
('Alice Johnson', 'alice@suffolk.edu', 'Computer Science'),
('Bob Lee', 'bob@suffolk.edu', 'Math'),
('Carla Gomez', 'carla@suffolk.edu', 'Biology'),
('David Wong', 'david@suffolk.edu', 'Computer Science'),
('Emma Patel', 'emma@suffolk.edu', 'History'),
('Ishaan Rajpal', 'ishaan@suffolk.edu', 'Computer Science'),
('Emma Watson', 'emma@suffolk.edu', 'Economics'),
('Draco Malfoy', 'draco@suffolk.edu', 'Physics'),
('Jenna Ortega', 'jenna@suffolk.edu', 'Chemistry'),
('Luke Skywalker', 'luke@suffolk.edu', 'Biology');

INSERT INTO course (name, credits) VALUES
('Intro to CS', 4),
('Database Systems', 4),
('Algorithms', 4),
('Discrete Math', 3),
('English Composition', 3),
('Python for Data Science', 4),
('Honors English', 3),
('Understanding NSSI', 1),
('Contemporary Politics', 4),
('Writing 101', 3);

INSERT INTO professor (name, department) VALUES
('Dr. Smith', 'Computer Science'),
('Dr. Johnson', 'Mathematics'),
('Dr. Brown', 'English'),
('Dr. Patel', 'Biology'),
('Dr. Lee', 'Computer Science'),
('Dr. Xu', 'Computer Science'),
('Dr. Jiang', 'History'),
('Dr. Dan', 'Chemistry'),
('Dr. Anthony', 'Economics'),
('Dr. Brian', 'Physics');

INSERT INTO enrollment (student_id, course_id, grade) VALUES
(1, 1, 'A'),
(2, 1, 'B+'),
(3, 1, 'B'),
(4, 3, 'A-'),
(5, 4, 'B'),
(2, 5, 'C+'),
(3, 2, 'C-'),
(1, 4, 'B+'),
(2, 3, 'A'),
(6, 6, 'A'),
(6, 1, 'A-'),
(7, 2, 'B'),
(7, 5, 'A'),
(8, 8, 'B+');

SELECT 
    s.id AS student_id,
    s.name AS student_name,
    c.id AS course_id,
    c.name AS course_name,
    e.grade
FROM enrollment e
JOIN student s ON e.student_id = s.id
JOIN course c ON e.course_id = c.id
ORDER BY s.id, c.id;

SELECT
    c.id AS course_id,
    c.name AS course_name,
    COUNT(e.student_id) AS total_students
FROM course c
LEFT JOIN enrollment e ON c.id = e.course_id
GROUP BY c.id, c.name
ORDER BY total_students DESC;

SELECT
    distinct s.name AS student,
	c.name AS course,
    e.grade
FROM enrollment e
JOIN student s ON e.student_id = s.id
JOIN course c ON e.course_id = c.id
ORDER BY s.name;


