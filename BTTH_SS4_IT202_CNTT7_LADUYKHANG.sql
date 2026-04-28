CREATE DATABASE OnlineLearning;

USE OnlineLearning;

-- BANG STUDENT
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- BANG INSTRUCTOR (TEACHER)
CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

-- BANG COURSE
CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

-- BANG DANG KY HOC
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id),
    
    UNIQUE (student_id, course_id)
);

-- KET QUAR HOC TAP
CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    midterm_score FLOAT CHECK (midterm_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id),
    
    UNIQUE (student_id, course_id)
);
-- THEM DU LIEU HOC SINH
INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A', '2000-01-01', 'a@gmail.com'),
('Tran Thi B', '2001-02-02', 'b@gmail.com'),
('Le Van C', '2002-03-03', 'c@gmail.com'),
('Pham Thi D', '2000-04-04', 'd@gmail.com'),
('Hoang Van E', '1999-05-05', 'e@gmail.com');

-- THEM DU LIEU SINH VIEN
INSERT INTO Instructor (full_name, email) VALUES
('Teacher A', 'ta@gmail.com'),
('Teacher B', 'tb@gmail.com'),
('Teacher C', 'tc@gmail.com'),
('Teacher D', 'td@gmail.com'),
('Teacher E', 'te@gmail.com');

-- THEM DU LIEU KHOAS HOC
INSERT INTO Course (course_name, description, total_sessions, instructor_id) VALUES
('SQL Basic', 'Hoc SQL co ban', 20, 1),
('Web Dev', 'Lap trinh web', 25, 2),
('Python', 'Lap trinh Python', 30, 3),
('Data Science', 'Khoa hoc du lieu', 40, 4),
('AI Intro', 'Nhap mon AI', 35, 5);

-- THEEM DU LIEU CHO BANG DANG KYS
INSERT INTO Enrollment (student_id, course_id, enroll_date) VALUES
(1,1,'2025-01-01'),
(1,2,'2025-01-02'),
(2,1,'2025-01-03'),
(3,3,'2025-01-04'),
(4,4,'2025-01-05');

-- KET QUA
INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
(1,1,8,9),
(1,2,7,8),
(2,1,6,7),
(3,3,9,9.5),
(4,4,5,6);

-- Cập nhật email sinh viên
UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

-- Cập nhật mô tả khóa học
UPDATE Course
SET description = 'Khoa hoc SQL nang cao'
WHERE course_id = 1;

-- Cập nhật điểm cuối kỳ
UPDATE Result
SET final_score = 9.8
WHERE student_id = 1 AND course_id = 1;

-- Xóa đăng ký lỗi
DELETE FROM Enrollment
WHERE enrollment_id = 5;

-- Xóa kết quả liên quan (nếu cần)
DELETE FROM Result
WHERE student_id = 4 AND course_id = 4;

-- Danh sách sinh viên
SELECT * FROM Student;

-- Danh sách giảng viên
SELECT * FROM Instructor;

-- Danh sách khóa học
SELECT * FROM Course;

-- Thông tin đăng ký
SELECT * FROM Enrollment;

-- Kết quả học tập
SELECT * FROM Result;

