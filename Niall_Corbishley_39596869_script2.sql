PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

-- Clear existing data so the script can be run again without PK conflicts
DELETE FROM payments;
DELETE FROM certificates;
DELETE FROM enrolments;
DELETE FROM staff_management;
DELETE FROM staff_support;
DELETE FROM staff_teaching;
DELETE FROM student_contacts;
DELETE FROM students;
DELETE FROM staff_global;
DELETE FROM courses;
DELETE FROM campus;

INSERT INTO campus (campusID, location, student_count) VALUES
(1, 'Manchester', 0),
(2, 'Manchester', 0),
(3, 'Preston', 0),
(4, 'London', 0),
(5, 'Chorley', 0);

INSERT INTO courses (courseID, courseName, annualFee, year) VALUES
(1, 'Animation', 9142, 2024),
(2, 'Post Modern Art', 10435, 2024),
(3, 'Art History', 8064, 2024),
(4, '3D Modeling', 11245, 2024),
(5, 'Cinematography', 11986, 2024),
(6, 'Music', 10321, 2024),
(7, 'Virtual Dance', 9230, 2024),
(8, 'Musical Theater', 11116, 2024),
(9, 'Graphic Design', 8846, 2024),
(10, 'Interior Design', 10209, 2024);

INSERT INTO students (studentID, campusID, courseID, firstName, lastName) VALUES
(1, 4, 10, 'Chris', 'Johnson'),
(2, 5, 10, 'Maisie', 'Miller'),
(3, 1, 7, 'Ella', 'Miller'),
(4, 1, 2, 'Ella', 'Williams'),
(5, 2, 6, 'Adam', 'Miller'),
(6, 4, 2, 'Adam', 'Miller'),
(7, 4, 6, 'Ella', 'Miller'),
(8, 4, 6, 'Adam', 'Johnson'),
(9, 2, 5, 'Adam', 'Miller'),
(10, 4, 4, 'Chris', 'Smith');

INSERT INTO student_contacts (contactID, studentID, name, relationship, phone, email) VALUES
(1, 1, 'Ella Williams', 'Next of Kin', '8648878338', 'ella@mail.com'),
(2, 2, 'Adam Paul', 'Partner', '8784546799', 'adam@mail.com'),
(3, 3, 'Adam Williams', 'Parent', '4596637677', 'adam@mail.com'),
(4, 4, 'Adam Paul', 'Guardian', '3881108042', 'adam@mail.com'),
(5, 5, 'Chris Smith', 'Guardian', '8192630509', 'chris@mail.com'),
(6, 6, 'Ella Miller', 'Partner', '5561411364', 'ella@mail.com'),
(7, 7, 'Ella Johnson', 'Guardian', '1261530772', 'ella@mail.com'),
(8, 8, 'Adam Paul', 'Next of Kin', '5147065832', 'adam@mail.com'),
(9, 9, 'Ella Johnson', 'Partner', '1711917448', 'ella@mail.com'),
(10, 10, 'Ella Williams', 'Partner', '8040287380', 'ella@mail.com');

INSERT INTO staff_global (staffID, firstName, lastName, role) VALUES
(1, 'Ella', 'Williams', 'TEACHER'),
(2, 'Adam', 'Williams', 'TEACHER'),
(3, 'Chris', 'Williams', 'TEACHER'),
(4, 'Ella', 'Williams', 'TEACHER'),
(5, 'Adam', 'Smith', 'TEACHER'),
(6, 'Ella', 'Williams', 'TEACHER'),
(7, 'Maisie', 'Johnson', 'TEACHER'),
(8, 'Maisie', 'Williams', 'TEACHER'),
(9, 'Adam', 'Johnson', 'SUPPORT'),
(10, 'Ella', 'Smith', 'SUPPORT'),
(11, 'Ella', 'Williams', 'SUPPORT'),
(12, 'Ella', 'Smith', 'SUPPORT'),
(13, 'Chris', 'Miller', 'SUPPORT'),
(14, 'Ella', 'Smith', 'SUPPORT'),
(15, 'Adam', 'Smith', 'SUPPORT'),
(16, 'Ella', 'Paul', 'MANAGEMENT'),
(17, 'Maisie', 'Smith', 'MANAGEMENT'),
(18, 'Chris', 'Johnson', 'MANAGEMENT'),
(19, 'Maisie', 'Smith', 'MANAGEMENT'),
(20, 'Chris', 'Miller', 'MANAGEMENT');

INSERT INTO staff_teaching (teachingID, staffID, courseID) VALUES
(1, 1, 10),
(2, 2, 7),
(3, 3, 8),
(4, 4, 7),
(5, 5, 8),
(6, 6, 6),
(7, 7, 10),
(8, 8, 8),
(9, 16, 10),
(10, 17, 1),
(11, 18, 7),
(12, 19, 10),
(13, 20, 3);

INSERT INTO staff_support (supportID, staffID, studentID) VALUES
(1, 9, 10),
(2, 10, 1),
(3, 11, 10),
(4, 12, 4),
(5, 13, 1),
(6, 14, 8),
(7, 15, 3),
(8, 16, 10),
(9, 17, 10),
(10, 18, 10),
(11, 19, 3),
(12, 20, 4);

INSERT INTO staff_management (managementID, staffID, permissionLevel) VALUES
(1, 16, 'FULL'),
(2, 17, 'FULL'),
(3, 18, 'FULL'),
(4, 19, 'FULL'),
(5, 20, 'FULL');

INSERT INTO enrolments (enrolmentID, studentID, courseID, startDate, endDate, status) VALUES
(1, 1, 10, '2024-09-01', '2026-06-30', 'ACTIVE'),
(2, 2, 7, '2024-09-01', '2026-06-30', 'ACTIVE'),
(3, 3, 2, '2024-09-01', '2026-06-30', 'ACTIVE'),
(4, 4, 3, '2024-09-01', '2026-06-30', 'ACTIVE'),
(5, 5, 10, '2024-09-01', '2026-06-30', 'ACTIVE'),
(6, 6, 7, '2024-09-01', '2026-06-30', 'ACTIVE'),
(7, 7, 2, '2024-09-01', '2026-06-30', 'ACTIVE'),
(8, 8, 2, '2024-09-01', '2026-06-30', 'ACTIVE'),
(9, 9, 5, '2024-09-01', '2026-06-30', 'ACTIVE'),
(10, 10, 1, '2024-09-01', '2026-06-30', 'ACTIVE');

INSERT INTO payments (paymentID, studentID, courseID, amountPaid, amountDue, paymentDate, status) VALUES
(1, 1, 10, 9000, 0, '2024-10-01', 'PAID'),
(2, 2, 4, 9000, 0, '2024-10-01', 'PAID'),
(3, 3, 2, 9000, 0, '2024-10-01', 'PAID'),
(4, 4, 6, 6000, 3000, '2024-10-01', 'PARTIAL'),
(5, 5, 5, 9000, 0, '2024-10-01', 'PAID'),
(6, 6, 3, 3000, 6000, '2024-10-01', 'PARTIAL'),
(7, 7, 4, 3000, 6000, '2024-10-01', 'PARTIAL'),
(8, 8, 10, 9000, 0, '2024-10-01', 'PAID'),
(9, 9, 10, 6000, 3000, '2024-10-01', 'PARTIAL'),
(10, 10, 2, 3000, 6000, '2024-10-01', 'PARTIAL');

INSERT INTO certificates (certificateID, studentID, courseID, issueDate) VALUES
(1, 1, 1, '2026-07-01'),
(2, 2, 3, '2026-07-01'),
(3, 3, 3, '2026-07-01'),
(4, 4, 5, '2026-07-01'),
(5, 5, 5, '2026-07-01'),
(6, 6, 10, '2026-07-01'),
(7, 7, 2, '2026-07-01'),
(8, 8, 10, '2026-07-01'),
(9, 9, 5, '2026-07-01'),
(10, 10, 5, '2026-07-01');

COMMIT;