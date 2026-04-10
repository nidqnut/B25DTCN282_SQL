USE SchoolDB;

CREATE TABLE Class (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    school_year VARCHAR(20)
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    class_id INT,
    FOREIGN KEY (class_id) REFERENCES Class(class_id)
);

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credits INT CHECK (credits > 0)
);

CREATE TABLE Enrollment (
    student_id INT,
    subject_id INT,
    enrollment_date DATE,
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);
