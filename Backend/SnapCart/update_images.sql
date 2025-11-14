-- Update product images with real Unsplash URLs
USE snapcart;

-- Clear existing images
DELETE FROM product_images;

-- Black Evening Dress (Product 31)
INSERT INTO product_images (product_id, image_url) VALUES
(31, 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=400'),
(31, 'https://images.unsplash.com/photo-1539008835657-9e8e9680c956?w=400');

-- Black Cocktail Dress (Product 32)
INSERT INTO product_images (product_id, image_url) VALUES
(32, 'https://images.unsplash.com/photo-1612336307429-8273f4caf533?w=400'),
(32, 'https://images.unsplash.com/photo-1585487000160-6ebcfceb0d03?w=400');

-- Black A-Line Dress (Product 33)
INSERT INTO product_images (product_id, image_url) VALUES
(33, 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400'),
(33, 'https://images.unsplash.com/photo-1591369822096-ffd140ec948f?w=400');

-- Men's Black Formal Shirt (Product 1)
INSERT INTO product_images (product_id, image_url) VALUES
(1, 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=400'),
(1, 'https://images.unsplash.com/photo-1602810319428-019690571b5b?w=400');

-- Men's White Formal Shirt (Product 2)
INSERT INTO product_images (product_id, image_url) VALUES
(2, 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400'),
(2, 'https://images.unsplash.com/photo-1562157873-818bc0726f68?w=400');

-- Men's Blue Casual Shirt (Product 3)
INSERT INTO product_images (product_id, image_url) VALUES
(3, 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400'),
(3, 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400');

-- Black Cotton T-Shirt (Product 4)
INSERT INTO product_images (product_id, image_url) VALUES
(4, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400'),
(4, 'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=400');

-- White Cotton T-Shirt (Product 5)
INSERT INTO product_images (product_id, image_url) VALUES
(5, 'https://images.unsplash.com/photo-1622445275463-afa2ab738c34?w=400'),
(5, 'https://images.unsplash.com/photo-1581655353564-df123a1eb820?w=400');

-- Navy Blue T-Shirt (Product 6)
INSERT INTO product_images (product_id, image_url) VALUES
(6, 'https://images.unsplash.com/photo-1586790170083-2f9ceadc732d?w=400'),
(6, 'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?w=400');

-- Slim Fit Blue Jeans (Product 7)
INSERT INTO product_images (product_id, image_url) VALUES
(7, 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400'),
(7, 'https://images.unsplash.com/photo-1604176354204-9268737828e4?w=400');

-- Black Skinny Jeans (Product 8)
INSERT INTO product_images (product_id, image_url) VALUES
(8, 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=400'),
(8, 'https://images.unsplash.com/photo-1582418702059-97ebafb35d09?w=400');

-- Casual Grey Jeans (Product 9)
INSERT INTO product_images (product_id, image_url) VALUES
(9, 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=400'),
(9, 'https://images.unsplash.com/photo-1473691955023-da1c49c95c78?w=400');

-- Women's products (starting from Product 10)

-- Floral Summer Dress (Product 10)
INSERT INTO product_images (product_id, image_url) VALUES
(10, 'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400'),
(10, 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400');

-- Red Evening Gown (Product 11)
INSERT INTO product_images (product_id, image_url) VALUES
(11, 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=400'),
(11, 'https://images.unsplash.com/photo-1585487000160-6ebcfceb0d03?w=400');

-- Blue Cocktail Dress (Product 12)
INSERT INTO product_images (product_id, image_url) VALUES
(12, 'https://images.unsplash.com/photo-1612336307429-8273f4caf533?w=400'),
(12, 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400');

-- Women's White Blouse (Product 13)
INSERT INTO product_images (product_id, image_url) VALUES
(13, 'https://images.unsplash.com/photo-1564859228273-274232fdb516?w=400'),
(13, 'https://images.unsplash.com/photo-1624206112918-f140f087f9b5?w=400');

-- Pink Cotton Blouse (Product 14)
INSERT INTO product_images (product_id, image_url) VALUES
(14, 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=400'),
(14, 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=400');

-- Black Formal Shirt Women (Product 15)
INSERT INTO product_images (product_id, image_url) VALUES
(15, 'https://images.unsplash.com/photo-1578932750294-f5075e85f44a?w=400'),
(15, 'https://images.unsplash.com/photo-1590736969955-71cc94901144?w=400');

-- Add more products with real images...
-- For remaining products, use placeholder
UPDATE products p
LEFT JOIN product_images pi ON p.id = pi.product_id
SET p.description = CONCAT(p.description, ' [Image pending]')
WHERE pi.id IS NULL;
