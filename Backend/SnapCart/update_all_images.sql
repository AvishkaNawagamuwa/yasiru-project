-- Complete image update for all products
USE snapcart;

-- Clear existing images
DELETE FROM product_images;

-- === MEN'S PRODUCTS ===

-- Shirts (1-3)
INSERT INTO product_images (product_id, image_url) VALUES
(1, 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=400'),
(2, 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400'),
(3, 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400');

-- T-Shirts (4-6)
INSERT INTO product_images (product_id, image_url) VALUES
(4, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400'),
(5, 'https://images.unsplash.com/photo-1622445275463-afa2ab738c34?w=400'),
(6, 'https://images.unsplash.com/photo-1586790170083-2f9ceadc732d?w=400');

-- Jeans (7-9)
INSERT INTO product_images (product_id, image_url) VALUES
(7, 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400'),
(8, 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=400'),
(9, 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=400');

-- Additional Men's Items (16-25)
INSERT INTO product_images (product_id, image_url) VALUES
(16, 'https://images.unsplash.com/photo-1602810319428-019690571b5b?w=400'),
(17, 'https://images.unsplash.com/photo-1562157873-818bc0726f68?w=400'),
(18, 'https://images.unsplash.com/photo-1618517351616-38fb9c5210c6?w=400'),
(19, 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'),
(20, 'https://images.unsplash.com/photo-1581655353564-df123a1eb820?w=400'),
(21, 'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?w=400'),
(22, 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400'),
(23, 'https://images.unsplash.com/photo-1584370848010-d7fe6bc767ec?w=400'),
(24, 'https://images.unsplash.com/photo-1599498675992-eba0c2a8dd55?w=400'),
(25, 'https://images.unsplash.com/photo-1608613304810-2d4dd52511a2?w=400');

-- === WOMEN'S PRODUCTS ===

-- Dresses (10-12, 26-30)
INSERT INTO product_images (product_id, image_url) VALUES
(10, 'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400'),
(11, 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=400'),
(12, 'https://images.unsplash.com/photo-1612336307429-8273f4caf533?w=400'),
(26, 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400'),
(27, 'https://images.unsplash.com/photo-1539008835657-9e8e9680c956?w=400'),
(28, 'https://images.unsplash.com/photo-1585487000160-6ebcfceb0d03?w=400'),
(29, 'https://images.unsplash.com/photo-1550639525-c97d455acf70?w=400'),
(30, 'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=400');

-- Shirts/Blouses (13-15, 34-36)
INSERT INTO product_images (product_id, image_url) VALUES
(13, 'https://images.unsplash.com/photo-1564859228273-274232fdb516?w=400'),
(14, 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=400'),
(15, 'https://images.unsplash.com/photo-1578932750294-f5075e85f44a?w=400'),
(34, 'https://images.unsplash.com/photo-1590736969955-71cc94901144?w=400'),
(35, 'https://images.unsplash.com/photo-1624206112918-f140f087f9b5?w=400'),
(36, 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=400');

-- Black Dresses (31-33)
INSERT INTO product_images (product_id, image_url) VALUES
(31, 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=400'),
(32, 'https://images.unsplash.com/photo-1612336307429-8273f4caf533?w=400'),
(33, 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400');

-- Sarees (37-42)
INSERT INTO product_images (product_id, image_url) VALUES
(37, 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?w=400'),
(38, 'https://images.unsplash.com/photo-1583391733956-6c78276477e2?w=400'),
(39, 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?w=400'),
(40, 'https://images.unsplash.com/photo-1610030469211-8d2069de003c?w=400'),
(41, 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?w=400'),
(42, 'https://images.unsplash.com/photo-1583391733981-f1428f89a0a3?w=400');

-- Kurtas (43-48)
INSERT INTO product_images (product_id, image_url) VALUES
(43, 'https://images.unsplash.com/photo-1583391733956-6c78276477e2?w=400'),
(44, 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?w=400'),
(45, 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?w=400'),
(46, 'https://images.unsplash.com/photo-1583391733981-f1428f89a0a3?w=400'),
(47, 'https://images.unsplash.com/photo-1617627143584-c2c6a4c5c60e?w=400'),
(48, 'https://images.unsplash.com/photo-1610030469211-8d2069de003c?w=400');

-- Jackets (49-55)
INSERT INTO product_images (product_id, image_url) VALUES
(49, 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=400'),
(50, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=400'),
(51, 'https://images.unsplash.com/photo-1548614090-90d5e1a17e9e?w=400'),
(52, 'https://images.unsplash.com/photo-1578932750294-f5075e85f44a?w=400'),
(53, 'https://images.unsplash.com/photo-1544923246-77bd1b52b43a?w=400'),
(54, 'https://images.unsplash.com/photo-1599210313425-e78bae8bb6ac?w=400'),
(55, 'https://images.unsplash.com/photo-1592878904946-b3cd8ae243d0?w=400');

-- Verify image count
SELECT 'Images added:' as status, COUNT(*) as total FROM product_images;
SELECT 'Products without images:' as status, COUNT(*) as total 
FROM products p 
LEFT JOIN product_images pi ON p.id = pi.product_id 
WHERE pi.id IS NULL;
