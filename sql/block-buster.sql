-- Database creation (optional, depending on the DBMS)
CREATE DATABASE CinePlusDB;
USE CinePlusDB;

-- Branches Table
-- Stores information for each physical store location.
CREATE TABLE Branches (
	branch_id INT PRIMARY KEY AUTO_INCREMENT,
	address VARCHAR(255) NOT NULL,
	phone_number VARCHAR(20) NOT NULL,
	branch_name VARCHAR(100)
);

-- Employees Table
-- Each employee is assigned to a single branch.
CREATE TABLE Employees (
	employee_id INT PRIMARY KEY AUTO_INCREMENT,
	full_name VARCHAR(150) NOT NULL,
	position VARCHAR(50) NOT NULL,
	salary DECIMAL(10, 2) NOT NULL,
	branch_id INT,
	FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

-- Customers Table
-- Stores information about the people who rent movies.
CREATE TABLE Customers (
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
	full_name VARCHAR(150) NOT NULL,
	address VARCHAR(255) NOT NULL,
	email VARCHAR(100) UNIQUE NOT NULL,
	phone_number VARCHAR(20) NOT NULL
);

-- Movies Table
-- Contains the general and unique information for each movie title.
CREATE TABLE Movies (
	movie_id INT PRIMARY KEY AUTO_INCREMENT,
	title VARCHAR(150) NOT NULL,
	genre VARCHAR(50),
	release_year INT,
	rating VARCHAR(10), -- e.g., 'PG-13', 'R', 'G'
	CHECK (release_year > 1888)
);

-- Copies Table
-- Each row represents a physical or digital copy of a movie.
-- It is associated with a movie from the catalog and a specific branch.
CREATE TABLE Copies (
	copy_id INT PRIMARY KEY AUTO_INCREMENT,
	movie_id INT NOT NULL,
	branch_id INT NOT NULL,
	format VARCHAR(20) NOT NULL, -- 'DVD', 'Blu-ray', 'Digital'
	status VARCHAR(50) DEFAULT 'Available', -- 'Available', 'Rented', 'Maintenance'
	FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
	FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

-- Rentals Table
-- This is the central transaction table that connects customers, copies, and employees.
CREATE TABLE Rentals (
	rental_id INT PRIMARY KEY AUTO_INCREMENT,
	copy_id INT NOT NULL,
	customer_id INT NOT NULL,
	employee_id INT NOT NULL,
	rental_date DATE NOT NULL,
	due_date DATE NOT NULL,
	return_date DATE, -- This is filled when the customer returns the movie
	rental_fee DECIMAL(8, 2) NOT NULL,
	late_fee DECIMAL(8, 2) DEFAULT 0.00,
	FOREIGN KEY (copy_id) REFERENCES Copies(copy_id),
	FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
	FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);
