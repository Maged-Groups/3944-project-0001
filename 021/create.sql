CREATE DATABASE IF NOT EXISTS `hr_system`;
DROP DATABASE IF EXISTS `hr_system`;

USE hr_system;

CREATE TABLE `employees` (
 id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
 first_name VARCHAR(20) NOT NULL,
 last_name VARCHAR(20) NOT NULL,
 email VARCHAR(30) NOT NULL UNIQUE,
 mobile VARCHAR(30) NOT NULL UNIQUE,
 username VARCHAR(30) NOT NULL UNIQUE,
 password VARCHAR(100) NOT NULL
);

CREATE TABLE `certificates` (
	id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT NOT NULL UNIQUE,
    certificate_name VARCHAR(500) NOT NULL,
    certificate_path VARCHAR(500) NOT NULL,
    certificate_year CHAR(4) NOT NULL,
    grade enum('A+', 'A', 'B') NOT NULL DEFAULT 'A+',
    employee_id INT UNSIGNED NOT NULL
    
);

DESCRIBE employees;