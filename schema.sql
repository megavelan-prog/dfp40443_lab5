
-- Pangkalan data pinjaman peralatan makmal
-- Lab equipment loan database

CREATE DATABASE IF NOT EXISTS lab_loan
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE lab_loan;

-- TABLE 1: categories
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- TABLE 2: equipment
CREATE TABLE equipment (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    code VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    FOREIGN KEY (category_id)
        REFERENCES categories (id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- TABLE 3: loans
CREATE TABLE loans (
    id INT AUTO_INCREMENT PRIMARY KEY,
    borrower_name VARCHAR(100) NOT NULL,
    loan_date DATE NOT NULL,
    returned_at DATETIME NULL
) ENGINE=InnoDB;

-- TABLE 4: loan_items
CREATE TABLE loan_items (
    loan_id INT NOT NULL,
    equipment_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (loan_id, equipment_id),
    FOREIGN KEY (loan_id)
        REFERENCES loans (id)
        ON DELETE CASCADE,
    FOREIGN KEY (equipment_id)
        REFERENCES equipment (id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;
