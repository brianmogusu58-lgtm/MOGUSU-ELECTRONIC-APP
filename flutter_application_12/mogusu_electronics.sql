DROP DATABASE IF EXISTS mogusu_electronics;
CREATE DATABASE mogusu_electronics
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE mogusu_electronics;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Fullname VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    `created-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    image VARCHAR(255),
    category VARCHAR(100) NOT NULL,
    rating DECIMAL(3, 1) DEFAULT 0,
    reviewCount INT DEFAULT 0,
    stock INT DEFAULT 0,
    sku VARCHAR(100) UNIQUE,
    `created-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (category),
    INDEX idx_sku (sku)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    `created-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_cart_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_cart_product
        FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_product (user_id, product_id),
    INDEX idx_user_id (user_id),
    INDEX idx_product_id (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    tax DECIMAL(10, 2) DEFAULT 0,
    shipping DECIMAL(10, 2) DEFAULT 0,
    status ENUM('pending', 'confirmed', 'shipped', 'delivered', 'cancelled') DEFAULT 'pending',
    payment_method VARCHAR(100),
    shipping_address TEXT,
    notes TEXT,
    `created-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_orders_user_id (user_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    `created-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    INDEX idx_order_id (order_id),
    INDEX idx_order_product_id (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    user_id INT NOT NULL,
    rating INT NOT NULL,
    comment TEXT,
    `created-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated-at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_reviews_product
        FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    CONSTRAINT fk_reviews_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_reviews_product_id (product_id),
    INDEX idx_reviews_user_id (user_id),
    CONSTRAINT chk_reviews_rating CHECK (rating >= 1 AND rating <= 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO products (name, description, price, image, category, rating, reviewCount, stock, sku) VALUES
('iPhone 15 Pro', 'Latest Apple smartphone with A17 Pro chip and advanced features', 999.99, 'assets/headphones.png', 'Phones', 4.8, 245, 50, 'IP15PRO001'),
('Samsung Galaxy S24', 'Flagship Android phone with AI features and excellent camera', 899.99, 'assets/headphones.png', 'Phones', 4.7, 312, 60, 'SGS24001'),
('MacBook Pro 16"', 'Powerful laptop for professionals with M3 Pro chip', 2499.99, 'assets/headphones.png', 'Laptops', 4.9, 189, 30, 'MBP16001'),
('Dell XPS 13', 'Compact and powerful ultrabook for productivity', 1299.99, 'assets/headphones.png', 'Laptops', 4.6, 267, 40, 'DXPS13001'),
('AirPods Pro Max', 'Premium wireless headphones with spatial audio', 549.99, 'assets/headphones.png', 'Headphones', 4.7, 156, 45, 'APP001'),
('Sony WH-1000XM5', 'Noise-cancelling headphones with premium sound quality', 399.99, 'assets/headphones.png', 'Headphones', 4.8, 421, 70, 'SONY1000XM5001'),
('iPad Air', 'Versatile tablet for work and entertainment with M1 chip', 599.99, 'assets/headphones.png', 'Tablets', 4.6, 203, 50, 'IPAD001'),
('Samsung Galaxy Tab S9', 'High-performance Android tablet with beautiful display', 799.99, 'assets/headphones.png', 'Tablets', 4.5, 178, 35, 'SGTABS9001'),
('USB-C Cable Pack', 'Quality USB cables - 3 pack, durable and fast charging', 29.99, 'assets/headphones.png', 'Accessories', 4.4, 89, 200, 'USBC3PACK001'),
('Wireless Charger', 'Fast charging pad compatible with all devices', 49.99, 'assets/headphones.png', 'Accessories', 4.6, 267, 150, 'WIRELESS001');
