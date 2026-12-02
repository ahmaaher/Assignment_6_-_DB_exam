-- 1. Add a new student named "Ali Ahmed", with email ali@gmail.com, and class_id = 2
USE school_system;

INSERT INTO class (class_name) VALUES ('Mathmatics'), ('Physics'), ('Programming');

INSERT INTO students (name, email, class_id)
    VALUES ('Ali Ahmed', 'ali@gmail.com', 2),
            ('Omar Mohammed', 'omar@gmail.com', 3),
            ('Saif Yaser', 'saif@gmail.com', 1);

-- ====================================================================================
-- 2. Update the name of the student whose ID is 3 to "Mohamed Adel" 
UPDATE students SET name = 'Mohamed Adel';

INSERT INTO students (name, email, class_id)
    VALUES ('Gamal Mohamed', 'gamal@gmail.com', 1),
            ('Taha Ehab', 'taha@gmail.com', 3),
            ('Menna Ahmed', 'menna@gmail.com', 3);

-- ====================================================================================
-- 3. Delete the student whose ID is 5
DELETE FROM students WHERE id = 5;

-- ====================================================================================
-- 4. Display all students in the table 
SELECT id, name FROM students;