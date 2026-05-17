PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS certificates;
DROP TABLE IF EXISTS enrolments;
DROP TABLE IF EXISTS staff_management;
DROP TABLE IF EXISTS staff_support;
DROP TABLE IF EXISTS staff_teaching;
DROP TABLE IF EXISTS student_contacts;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS staff_global;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS campus;

-- CAMPUS
CREATE TABLE campus (
    campusID INTEGER PRIMARY KEY,
    location TEXT NOT NULL,
    student_count INTEGER NOT NULL DEFAULT 0 CHECK (student_count >= 0)
);

-- COURSES
CREATE TABLE courses (
    courseID INTEGER PRIMARY KEY,
    courseName TEXT NOT NULL,
    annualFee REAL NOT NULL CHECK (annualFee >= 0),
    year INTEGER NOT NULL
);

-- STUDENTS
CREATE TABLE students (
    studentID INTEGER PRIMARY KEY,
    campusID INTEGER NOT NULL,
    courseID INTEGER NOT NULL,
    firstName TEXT NOT NULL,
    lastName TEXT NOT NULL,
    FOREIGN KEY (campusID) REFERENCES campus(campusID),
    FOREIGN KEY (courseID) REFERENCES courses(courseID)
);

-- STUDENT CONTACTS
CREATE TABLE student_contacts (
    contactID INTEGER PRIMARY KEY,
    studentID INTEGER NOT NULL,
    name TEXT NOT NULL,
    relationship TEXT NOT NULL,
    phone TEXT,
    email TEXT,
    FOREIGN KEY (studentID) REFERENCES students(studentID) ON DELETE CASCADE
);

-- STAFF GLOBAL
CREATE TABLE staff_global (
    staffID INTEGER PRIMARY KEY,
    firstName TEXT NOT NULL,
    lastName TEXT NOT NULL,
    role TEXT NOT NULL CHECK (role IN ('TEACHER', 'SUPPORT', 'MANAGEMENT'))
);

-- STAFF TEACHING
CREATE TABLE staff_teaching (
    teachingID INTEGER PRIMARY KEY,
    staffID INTEGER NOT NULL,
    courseID INTEGER NOT NULL,
    FOREIGN KEY (staffID) REFERENCES staff_global(staffID) ON DELETE CASCADE,
    FOREIGN KEY (courseID) REFERENCES courses(courseID)
);

-- STAFF SUPPORT
CREATE TABLE staff_support (
    supportID INTEGER PRIMARY KEY,
    staffID INTEGER NOT NULL,
    studentID INTEGER NOT NULL,
    FOREIGN KEY (staffID) REFERENCES staff_global(staffID) ON DELETE CASCADE,
    FOREIGN KEY (studentID) REFERENCES students(studentID) ON DELETE CASCADE
);

-- STAFF MANAGEMENT
CREATE TABLE staff_management (
    managementID INTEGER PRIMARY KEY,
    staffID INTEGER NOT NULL UNIQUE,
    permissionLevel TEXT NOT NULL DEFAULT 'FULL',
    FOREIGN KEY (staffID) REFERENCES staff_global(staffID) ON DELETE CASCADE
);

-- ENROLMENTS
CREATE TABLE enrolments (
    enrolmentID INTEGER PRIMARY KEY,
    studentID INTEGER NOT NULL,
    courseID INTEGER NOT NULL,
    startDate TEXT NOT NULL,
    endDate TEXT,
    status TEXT NOT NULL CHECK (status IN ('ACTIVE', 'COMPLETED', 'WITHDRAWN')),
    FOREIGN KEY (studentID) REFERENCES students(studentID) ON DELETE CASCADE,
    FOREIGN KEY (courseID) REFERENCES courses(courseID)
);

-- CERTIFICATES
CREATE TABLE certificates (
    certificateID INTEGER PRIMARY KEY,
    studentID INTEGER NOT NULL,
    courseID INTEGER NOT NULL,
    issueDate TEXT NOT NULL,
    FOREIGN KEY (studentID) REFERENCES students(studentID) ON DELETE CASCADE,
    FOREIGN KEY (courseID) REFERENCES courses(courseID)
);

-- PAYMENTS
CREATE TABLE payments (
    paymentID INTEGER PRIMARY KEY,
    studentID INTEGER NOT NULL,
    courseID INTEGER NOT NULL,
    amountPaid REAL DEFAULT 0 CHECK (amountPaid >= 0),
    amountDue REAL NOT NULL CHECK (amountDue >= 0),
    paymentDate TEXT,
    status TEXT NOT NULL CHECK (status IN ('PAID', 'PARTIAL', 'OUTSTANDING')),
    FOREIGN KEY (studentID) REFERENCES students(studentID) ON DELETE CASCADE,
    FOREIGN KEY (courseID) REFERENCES courses(courseID)
);

-- Business rules
CREATE TRIGGER enforce_staff_role_teaching
BEFORE INSERT ON staff_teaching
FOR EACH ROW
BEGIN
    SELECT CASE
        WHEN (SELECT role FROM staff_global WHERE staffID = NEW.staffID) = 'SUPPORT'
        THEN RAISE(ABORT, 'Support staff cannot be teachers')
    END;
END;

CREATE TRIGGER enforce_staff_role_support
BEFORE INSERT ON staff_support
FOR EACH ROW
BEGIN
    SELECT CASE
        WHEN (SELECT role FROM staff_global WHERE staffID = NEW.staffID) = 'TEACHER'
        THEN RAISE(ABORT, 'Teachers cannot be support staff')
    END;
END;

CREATE TRIGGER enforce_staff_management_role
BEFORE INSERT ON staff_management
FOR EACH ROW
BEGIN
    SELECT CASE
        WHEN (SELECT role FROM staff_global WHERE staffID = NEW.staffID) <> 'MANAGEMENT'
        THEN RAISE(ABORT, 'Only MANAGEMENT staff can be added to staff_management')
    END;
END;

-- One active enrolment per student
CREATE UNIQUE INDEX IF NOT EXISTS one_active_enrolment_per_student
ON enrolments(studentID)
WHERE status = 'ACTIVE';

COMMIT;