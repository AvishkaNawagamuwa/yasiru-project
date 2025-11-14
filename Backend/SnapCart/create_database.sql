-- Create and setup SnapCart database

CREATE DATABASE IF NOT EXISTS snapcart;
USE snapcart;

-- Drop existing tables if they exist
DROP TABLE IF EXISTS product_occasions;
DROP TABLE IF EXISTS product_sizes;
DROP TABLE IF EXISTS product_images;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS occasions;
DROP TABLE IF EXISTS sizes;
DROP TABLE IF EXISTS categories;

-- Create Categories Table
CREATE TABLE categories (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Create Products Table
CREATE TABLE products (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    gender VARCHAR(20) NOT NULL,
    color VARCHAR(50),
    price DECIMAL(10, 2) NOT NULL,
    category_id BIGINT NOT NULL,
    description TEXT,
    style VARCHAR(50),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Create Product Images Table
CREATE TABLE product_images (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    product_id BIGINT NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- Create Sizes Table
CREATE TABLE sizes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    size_name VARCHAR(20) NOT NULL UNIQUE
);

-- Create Product Sizes Junction Table
CREATE TABLE product_sizes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    product_id BIGINT NOT NULL,
    size_id BIGINT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (size_id) REFERENCES sizes(id) ON DELETE CASCADE,
    UNIQUE KEY unique_product_size (product_id, size_id)
);

-- Create Occasions Table
CREATE TABLE occasions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Create Product Occasions Junction Table
CREATE TABLE product_occasions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    product_id BIGINT NOT NULL,
    occasion_id BIGINT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (occasion_id) REFERENCES occasions(id) ON DELETE CASCADE,
    UNIQUE KEY unique_product_occasion (product_id, occasion_id)
);

-- Create Indexes for Performance
CREATE INDEX idx_product_gender ON products(gender);
CREATE INDEX idx_product_color ON products(color);
CREATE INDEX idx_product_price ON products(price);
CREATE INDEX idx_product_style ON products(style);

-- Insert Categories
INSERT INTO categories (name) VALUES
('T-Shirt'),
('Shirt'),
('Jeans'),
('Trousers'),
('Dress'),
('Skirt'),
('Jacket'),
('Saree'),
('Kurta'),
('Shorts'),
('Blazer'),
('Hoodie');

-- Insert Occasions
INSERT INTO occasions (name) VALUES
('Casual'),
('Party'),
('Wedding'),
('Office'),
('Formal'),
('Beach'),
('Sports'),
('Traditional');

-- Insert Sizes
INSERT INTO sizes (size_name) VALUES
('XS'),
('S'),
('M'),
('L'),
('XL'),
('XXL'),
('28'),
('30'),
('32'),
('34'),
('36'),
('38'),
('40');

-- Insert Sample Products (Men's Clothing)
INSERT INTO products (name, gender, color, price, category_id, description, style) VALUES
('Classic Black T-Shirt', 'Men', 'Black', 599.00, 1, 'Premium cotton black t-shirt for everyday wear', 'Casual'),
('Navy Blue Formal Shirt', 'Men', 'Blue', 1299.00, 2, 'Professional navy blue formal shirt', 'Formal'),
('Dark Blue Jeans', 'Men', 'Blue', 1899.00, 3, 'Comfortable slim fit dark blue jeans', 'Casual'),
('Black Formal Trousers', 'Men', 'Black', 1599.00, 4, 'Classic black formal trousers for office', 'Formal'),
('Leather Jacket', 'Men', 'Black', 4999.00, 7, 'Genuine leather jacket for style', 'Party'),
('White Formal Shirt', 'Men', 'White', 1199.00, 2, 'Crisp white formal shirt', 'Formal'),
('Red T-Shirt', 'Men', 'Red', 499.00, 1, 'Bright red casual t-shirt', 'Casual'),
('Grey Hoodie', 'Men', 'Grey', 1799.00, 12, 'Comfortable grey hoodie with pocket', 'Casual'),
('Black Shorts', 'Men', 'Black', 799.00, 10, 'Cotton black shorts for sports', 'Sports'),
('Navy Blue Blazer', 'Men', 'Blue', 3999.00, 11, 'Elegant navy blue blazer', 'Formal'),
('White T-Shirt', 'Men', 'White', 549.00, 1, 'Basic white cotton t-shirt', 'Casual'),
('Light Blue Shirt', 'Men', 'Blue', 1099.00, 2, 'Light blue casual shirt', 'Casual'),
('Black Jeans', 'Men', 'Black', 1999.00, 3, 'Stylish black jeans', 'Casual'),
('Grey Trousers', 'Men', 'Grey', 1499.00, 4, 'Comfortable grey trousers', 'Office'),
('Brown Leather Jacket', 'Men', 'Brown', 5499.00, 7, 'Brown leather jacket', 'Party'),
('Pink T-Shirt', 'Men', 'Pink', 599.00, 1, 'Trendy pink t-shirt', 'Casual'),
('Green Shirt', 'Men', 'Green', 1249.00, 2, 'Olive green casual shirt', 'Casual'),
('Blue Denim Jacket', 'Men', 'Blue', 2499.00, 7, 'Classic denim jacket', 'Casual'),
('Khaki Shorts', 'Men', 'Beige', 899.00, 10, 'Khaki cargo shorts', 'Casual'),
('Black Hoodie', 'Men', 'Black', 1899.00, 12, 'Premium black hoodie', 'Casual'),
('Yellow T-Shirt', 'Men', 'Yellow', 499.00, 1, 'Bright yellow t-shirt', 'Casual'),
('Purple Shirt', 'Men', 'Purple', 1399.00, 2, 'Elegant purple formal shirt', 'Formal'),
('Light Blue Jeans', 'Men', 'Blue', 1799.00, 3, 'Faded light blue jeans', 'Casual'),
('Beige Trousers', 'Men', 'Beige', 1599.00, 4, 'Beige formal trousers', 'Office'),
('Grey Blazer', 'Men', 'Grey', 4299.00, 11, 'Charcoal grey blazer', 'Formal');

-- Insert Sample Products (Women's Clothing)
INSERT INTO products (name, gender, color, price, category_id, description, style) VALUES
('Black Evening Dress', 'Women', 'Black', 2999.00, 5, 'Elegant black evening dress', 'Party'),
('Red Saree', 'Women', 'Red', 3499.00, 8, 'Traditional red silk saree', 'Wedding'),
('Blue Denim Jeans', 'Women', 'Blue', 1699.00, 3, 'Comfortable blue denim jeans', 'Casual'),
('White T-Shirt', 'Women', 'White', 599.00, 1, 'Basic white cotton t-shirt', 'Casual'),
('Pink Dress', 'Women', 'Pink', 2499.00, 5, 'Floral pink dress', 'Party'),
('Black Skirt', 'Women', 'Black', 1299.00, 6, 'Classic black A-line skirt', 'Office'),
('Yellow Kurta', 'Women', 'Yellow', 1899.00, 9, 'Bright yellow cotton kurta', 'Traditional'),
('Blue Shirt', 'Women', 'Blue', 1199.00, 2, 'Sky blue formal shirt', 'Office'),
('Red T-Shirt', 'Women', 'Red', 549.00, 1, 'Casual red t-shirt', 'Casual'),
('Green Dress', 'Women', 'Green', 2799.00, 5, 'Emerald green party dress', 'Party'),
('White Saree', 'Women', 'White', 2999.00, 8, 'Pure white saree', 'Wedding'),
('Black Jeans', 'Women', 'Black', 1799.00, 3, 'Skinny black jeans', 'Casual'),
('Purple Dress', 'Women', 'Purple', 3199.00, 5, 'Royal purple evening gown', 'Party'),
('Grey Trousers', 'Women', 'Grey', 1399.00, 4, 'Grey formal trousers', 'Office'),
('Orange Kurta', 'Women', 'Orange', 1799.00, 9, 'Orange ethnic kurta', 'Traditional'),
('Blue Skirt', 'Women', 'Blue', 1199.00, 6, 'Navy blue pencil skirt', 'Office'),
('Pink Saree', 'Women', 'Pink', 3299.00, 8, 'Light pink silk saree', 'Wedding'),
('White Dress', 'Women', 'White', 2899.00, 5, 'White cocktail dress', 'Party'),
('Black T-Shirt', 'Women', 'Black', 599.00, 1, 'Black basic t-shirt', 'Casual'),
('Red Dress', 'Women', 'Red', 3499.00, 5, 'Stunning red party dress', 'Party'),
('Blue Kurta', 'Women', 'Blue', 1899.00, 9, 'Blue traditional kurta', 'Traditional'),
('Beige Trousers', 'Women', 'Beige', 1499.00, 4, 'Beige formal pants', 'Office'),
('Green Saree', 'Women', 'Green', 3599.00, 8, 'Green silk saree', 'Wedding'),
('Yellow Dress', 'Women', 'Yellow', 2699.00, 5, 'Sunny yellow dress', 'Casual'),
('White Skirt', 'Women', 'White', 1399.00, 6, 'White maxi skirt', 'Casual'),
('Black Dress', 'Women', 'Black', 3299.00, 5, 'Little black dress', 'Party'),
('Pink T-Shirt', 'Women', 'Pink', 549.00, 1, 'Baby pink t-shirt', 'Casual'),
('Blue Saree', 'Women', 'Blue', 3399.00, 8, 'Royal blue saree', 'Wedding'),
('Grey Dress', 'Women', 'Grey', 2599.00, 5, 'Grey casual dress', 'Casual'),
('Red Kurta', 'Women', 'Red', 1999.00, 9, 'Bright red kurta', 'Traditional');

-- Link products with images (using placeholder for now)
INSERT INTO product_images (product_id, image_url) 
SELECT id, '/assets/placeholder.jpg' FROM products;

-- Link products with sizes
INSERT INTO product_sizes (product_id, size_id)
SELECT p.id, s.id FROM products p
CROSS JOIN sizes s
WHERE s.size_name IN ('S', 'M', 'L', 'XL')
AND p.category_id IN (1, 2, 5, 6, 7, 8, 9, 12);

INSERT INTO product_sizes (product_id, size_id)
SELECT p.id, s.id FROM products p
CROSS JOIN sizes s
WHERE s.size_name IN ('28', '30', '32', '34', '36')
AND p.category_id IN (3, 4);

-- Link products with occasions
INSERT INTO product_occasions (product_id, occasion_id)
SELECT p.id, o.id FROM products p
CROSS JOIN occasions o
WHERE (p.style = 'Casual' AND o.name = 'Casual')
   OR (p.style = 'Formal' AND o.name IN ('Formal', 'Office'))
   OR (p.style = 'Party' AND o.name = 'Party')
   OR (p.style = 'Traditional' AND o.name IN ('Traditional', 'Wedding'))
   OR (p.style = 'Sports' AND o.name = 'Sports');

-- Verify the data
SELECT 'Categories' as TableName, COUNT(*) as RecordCount FROM categories
UNION ALL
SELECT 'Products', COUNT(*) FROM products
UNION ALL
SELECT 'Occasions', COUNT(*) FROM occasions
UNION ALL
SELECT 'Sizes', COUNT(*) FROM sizes
UNION ALL
SELECT 'Product Images', COUNT(*) FROM product_images
UNION ALL
SELECT 'Product Sizes', COUNT(*) FROM product_sizes
UNION ALL
SELECT 'Product Occasions', COUNT(*) FROM product_occasions;
