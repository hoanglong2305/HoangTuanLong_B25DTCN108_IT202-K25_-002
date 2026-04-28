CREATE DATABASE gym_manager;
USE gym_manager;

CREATE TABLE members(
	member_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    membership_type VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE trainers(
	trainer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    experience INT NOT NULL,
    salary DECIMAL(12,2) NOT NULL
);

CREATE TABLE classes(
	class_id VARCHAR(5) PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL UNIQUE,
    trainer_id VARCHAR(5),
    schedule_time DATETIME NOT NULL,
    max_capacity INT NOT NULL,
    fee DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);

CREATE TABLE enrollments(
	enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    class_id VARCHAR(5),
    member_id VARCHAR(5),
    status VARCHAR(20) NOT NULL,
    enroll_date DATE NOT NULL,
    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- câu 2
ALTER TABLE enrollments
ADD UNIQUE(class_id, member_id);

-- câu 3
INSERT INTO members
VALUE
('M01','Nguyễn Văn An','an.nguyen@gmail.com', '0912345678','Premium','2025-01-15'),
('M02','Trần Thị Bình','binh.tran@gmail.com', '0987654321','VIP','2025-02-20'),
('M03','Lê Hoàng Cường','cuong.le@gmail.com', '0978123456','Basic','2025-03-10'),
('M04','Phạm Minh Dũng','dung.pham@gmail.com', '0909876543','Premium','2025-04-05');

INSERT INTO trainers (trainer_id, full_name, specialty, experience,salary)
VALUES
('T01','Coach Alex','Strength Training',8,25000000.00),
('T02','Huấn luyện viên Lan','Yoga & Pilates',6,18000000.00),
('T03','Coach Minh','Functional Fitness',10,30000000.00);

INSERT INTO classes
VALUES
('C01','Morning Strength','T01','2025-11-10 06:30:00',20,150000.00),
('C02','Yoga Flow','T02','2025-11-10 17:30:00',15,120000.00),
('C03','HIIT Burn','T03','2025-11-11 18:00:00',18,180000.00),
('C04','Power Lifting','T01','2025-11-12 07:00:00',12,200000.00);

INSERT INTO enrollments (class_id, member_id, status, enroll_date)
VALUES
('C01','M01','Confirmed','2025-11-01'),
('C02','M02','Confirmed','2025-11-02'),
('C01','M03','Cancelled','2025-11-03'),
('C04','M01','Confirmed','2025-11-05'),
('C03','M04','Pending','2025-11-06');

-- câu 4
UPDATE classes
SET fee = fee * 1.2
WHERE class_id = 'C03';

SELECT * FROM classes;

-- câu 5
UPDATE members
SET membership_type = 'VIP Elite'
WHERE member_id = 'M02';

SELECT * FROM members;

-- câu 6
DELETE FROM enrollments
WHERE status = 'Cancelled';

SELECT * FROM enrollments;

-- câu 7
ALTER TABLE classes
MODIFY COLUMN fee 
DECIMAL(10,2) CHECK(fee>=0);

-- câu 8
ALTER TABLE enrollments
MODIFY COLUMN status
VARCHAR(20) DEFAULT 'Pending';

-- câu 9
ALTER TABLE members
ADD COLUMN gender VARCHAR(10) CHECK (gender IN('Male','Female','Other'));

-- câu 10
SELECT c.class_name FROM classes c
JOIN trainers t
ON c.trainer_id = t.trainer_id
WHERE t.specialty LIKE '%Strength%' OR t.specialty LIKE '%Fitness%';

-- câu 11
SELECT full_name, email FROM members
WHERE full_name LIKE '%n%';

-- câu 12
SELECT class_id, class_name, schedule_time FROM classes
ORDER BY schedule_time ASC;

-- câu 13
SELECT * FROM classes
ORDER BY fee ASC
LIMIT 3;

-- câu 14
SELECT c.class_name, t.specialty FROM classes c
JOIN trainers t
ON c.trainer_id = t.trainer_id
LIMIT 2 OFFSET 1;

-- câu 15
UPDATE classes
SET fee = fee * 0.85
WHERE schedule_time < '2025-11-10 12:00:00' OR (schedule_time < '2025-11-12 12:00:00' AND schedule_time > '2025-11-12 00:00:00');

SELECT * FROM classes;

-- câu 16
SELECT UPPER(full_name) FROM members;

-- câu 17
DELETE FROM classes
WHERE fee = 0;

-- câu 18
SELECT e.enrollment_id, m.full_name, c.class_name, t.full_name FROM enrollments e
JOIN classes c
ON e.class_id = c.class_id
JOIN members m
ON m.member_id = e.member_id
JOIN trainers t
ON t.trainer_id = c.trainer_id
WHERE e.status = 'Confirmed';

-- câu 19
SELECT c.class_name, c.schedule_time FROM classes c
JOIN  enrollments e
ON e.class_id = c.class_id
LEFT JOIN members m
ON m.member_id = e.member_id;

-- câu 20
SELECT status, COUNT(status) FROM enrollments
GROUP BY status;

-- câu 21
SELECT m.full_name, COUNT(class_id) FROM enrollments e
JOIN members m
ON m.member_id = e.member_id
GROUP BY m.full_name
HAVING COUNT(class_id) >= 2;

-- câu 22
SELECT * FROM classes
WHERE fee > (SELECT AVG(fee) FROM classes);

-- câu 23
SELECT m.full_name, m.membership_type FROM enrollments e
JOIN classes c
ON c.class_id = e.class_id
JOIN members m
ON m.member_id = e.member_id
WHERE class_name = 'Morning Strength';

SELECT * FROM classes
WHERE schedule_time >= '2025-11-01 00:00:00' 
AND schedule_time < '2025-12-01 00:00:00';


