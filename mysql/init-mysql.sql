-- Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS library_sql;

-- Use the newly created database
USE library_sql;

-- Create a dedicated user for the application
-- Note: 'IF NOT EXISTS' for CREATE USER is available in MySQL 5.7.6+
-- For older versions, you might need to run this command without 'IF NOT EXISTS'
-- and handle potential errors if the user already exists.
CREATE USER IF NOT EXISTS 'user'@'%' IDENTIFIED BY 'pass';

-- Grant all privileges on the library_sql database to the new user
GRANT ALL PRIVILEGES ON library_sql.* TO 'user'@'%';

-- Apply the privileges
FLUSH PRIVILEGES;


-- ----------------------------
-- Table structure for students
-- ----------------------------
DROP TABLE IF EXISTS `students`;
CREATE TABLE `students` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `student_id` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_student_id` (`student_id`),
  UNIQUE KEY `uk_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of students
-- ----------------------------
INSERT INTO `students` (name, student_id, email) VALUES
('Alice Johnson', 'S123456', 'alice.johnson@example.com'),
('Bob Williams', 'S123457', 'bob.williams@example.com'),
('Charlie Brown', 'S123458', 'charlie.brown@example.com'),
('Diana Miller', 'S123459', 'diana.miller@example.com'),
('Ethan Davis', 'S123460', 'ethan.davis@example.com'),
('Fiona Garcia', 'S123461', 'fiona.garcia@example.com'),
('George Rodriguez', 'S123462', 'george.rodriguez@example.com'),
('Hannah Wilson', 'S123463', 'hannah.wilson@example.com'),
('Ian Martinez', 'S123464', 'ian.martinez@example.com'),
('Jane Taylor', 'S123465', 'jane.taylor@example.com');
