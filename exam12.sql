create database practice12;
use practice12;

CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50)
);

CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2),

    PRIMARY KEY (StudentID, CourseID),
    
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

-- cau 1
create view ViewStudentBasic as 
select 
StudentID, FullName, DeptName 
from Student s
join department d on d.deptId = s.deptId;

-- cau 2
create index idxFullName on student(fullName);

-- cau 3
DELIMITER //

CREATE PROCEDURE GetStudentsIT()
BEGIN
    SELECT 
        s.StudentID,
        s.FullName,
        s.Gender,
        s.BirthDate,
        d.DeptName
    FROM Student s
    JOIN Department d ON d.DeptID = s.DeptID
    WHERE d.DeptName = 'Information Technology';
END //
DELIMITER ;
call GetStudentsIT();

drop procedure GetStudentsIT;

-- cau 4
create view ViewStudentCountByDept as 
select  DeptName, count(studentId) as TotalStudents
From Student s
JOIN Department d ON d.DeptID = s.DeptID
group by deptName;

drop view ViewStudentCountByDept;

select * from ViewStudentCountByDept;

select DeptName, totalStudents
from ViewStudentCountByDept
order by totalStudents desc
limit 1;

-- cau 5
delimiter //
create procedure  GetTopScoreStudent(in varCourseID VARCHAR(6))
begin 
select fullName, score
from student s
join enrollment e on e.studentId = s.studentId
where e.CourseID = varCourseID
order by score desc
limit 1;
end//
delimiter ;

call GetTopScoreStudent('C00001');






