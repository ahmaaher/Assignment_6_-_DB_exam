CREATE DATABASE IF NOT EXISTS school_system;
USE school_system;

CREATE TABLE students (
	id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    class_id INT
);

CREATE TABLE class (
	id INT PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(100)
);

ALTER TABLE students ADD CONSTRAINT fk_class_id FOREIGN KEY (class_id) REFERENCES class(id) ON UPDATE CASCADE ON DELETE CASCADE;