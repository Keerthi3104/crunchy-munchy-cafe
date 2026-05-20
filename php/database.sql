-- ============================================================
-- Crunchy Munchy Cafe – Database Setup
-- Run this file in phpMyAdmin or MySQL CLI:
--   mysql -u root -p < database.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS crunchy_munchy;
USE crunchy_munchy;

-- Reservations Table
CREATE TABLE IF NOT EXISTS reservations (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    name              VARCHAR(100)  NOT NULL,
    email             VARCHAR(150)  NOT NULL,
    phone             VARCHAR(20)   NOT NULL,
    reservation_date  DATE          NOT NULL,
    reservation_time  TIME          NOT NULL,
    guests            VARCHAR(10)   NOT NULL,
    special_requests  TEXT,
    status            ENUM('pending','confirmed','cancelled') DEFAULT 'pending',
    created_at        DATETIME      DEFAULT CURRENT_TIMESTAMP
);

-- Contact Messages Table
CREATE TABLE IF NOT EXISTS contact_messages (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(150) NOT NULL,
    subject    VARCHAR(200) NOT NULL,
    message    TEXT         NOT NULL,
    is_read    TINYINT(1)   DEFAULT 0,
    created_at DATETIME     DEFAULT CURRENT_TIMESTAMP
);

-- Menu Items Table (optional – for dynamic menu)
CREATE TABLE IF NOT EXISTS menu_items (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(150)  NOT NULL,
    description TEXT,
    category    ENUM('starters','mains','desserts','drinks') NOT NULL,
    price       DECIMAL(8,2)  NOT NULL,
    is_veg      TINYINT(1)    DEFAULT 1,
    is_available TINYINT(1)   DEFAULT 1,
    created_at  DATETIME      DEFAULT CURRENT_TIMESTAMP
);

-- Sample Menu Data
INSERT INTO menu_items (name, description, category, price, is_veg) VALUES
('Veg Momos',        'Steamed dumplings filled with spiced vegetables.',           'starters', 80.00, 1),
('Chicken Wings',    'Crispy wings tossed in tangy BBQ sauce.',                    'starters', 150.00, 0),
('Onion Rings',      'Golden, crispy rings served with dip.',                      'starters', 70.00, 1),
('Butter Chicken',   'Tender chicken in rich, creamy tomato gravy.',               'mains',    180.00, 0),
('Margherita Pizza', 'Classic Italian with mozzarella and fresh basil.',           'mains',    220.00, 1),
('Garden Salad',     'Crispy greens, tomatoes, and house dressing.',               'mains',    120.00, 1),
('Veg Noodles',      'Stir-fried noodles with seasonal vegetables.',               'mains',    130.00, 1),
('Caramel Custard',  'Silky smooth custard with golden caramel.',                  'desserts', 90.00, 1),
('Chocolate Brownie','Warm fudgy brownie with vanilla ice cream.',                 'desserts', 110.00, 1),
('Fresh Lime Soda',  'Refreshing lime with a hint of mint.',                       'drinks',   60.00, 1),
('Mango Lassi',      'Thick, creamy mango yogurt drink.',                          'drinks',   80.00, 1);
