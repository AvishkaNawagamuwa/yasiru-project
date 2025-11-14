-- Database Schema for SnapCart AI Chatbot

-- Create Categories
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

-- Create Occasions
INSERT INTO occasions (name) VALUES
('Casual'),
('Party'),
('Wedding'),
('Office'),
('Formal'),
('Beach'),
('Sports'),
('Traditional');

-- Create Sizes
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

-- Sample Products (100+ entries)

-- Men's Wear
INSERT INTO products (name, gender, color, price, category_id, description, style) VALUES
('Classic Black T-Shirt', 'Men', 'Black', 599.00, 1, 'Premium cotton black t-shirt for everyday wear', 'Casual'),
('Navy Blue Formal Shirt', 'Men', 'Blue', 1299.00, 2, 'Professional navy blue formal shirt', 'Formal'),
('Dark Blue Slim Fit Jeans', 'Men', 'Blue', 1899.00, 3, 'Comfortable slim fit jeans', 'Modern'),
('Black Formal Trousers', 'Men', 'Black', 1599.00, 4, 'Perfect for office and formal events', 'Formal'),
('White Casual Shirt', 'Men', 'White', 999.00, 2, 'Crisp white shirt for any occasion', 'Casual'),
('Grey Polo T-Shirt', 'Men', 'Grey', 799.00, 1, 'Comfortable polo style t-shirt', 'Casual'),
('Beige Chino Trousers', 'Men', 'Beige', 1699.00, 4, 'Stylish beige chinos', 'Modern'),
('Black Leather Jacket', 'Men', 'Black', 4999.00, 7, 'Premium leather jacket', 'Modern'),
('Red Party Shirt', 'Men', 'Red', 1499.00, 2, 'Bold red shirt for parties', 'Modern'),
('Charcoal Grey Blazer', 'Men', 'Grey', 3999.00, 11, 'Professional charcoal blazer', 'Formal'),

('White Linen Shirt', 'Men', 'White', 1399.00, 2, 'Breathable linen shirt for summer', 'Casual'),
('Black Skinny Jeans', 'Men', 'Black', 1999.00, 3, 'Trendy black skinny jeans', 'Modern'),
('Blue Denim Jacket', 'Men', 'Blue', 2499.00, 7, 'Classic denim jacket', 'Casual'),
('Green Polo Shirt', 'Men', 'Green', 899.00, 2, 'Fresh green polo', 'Casual'),
('Brown Cargo Shorts', 'Men', 'Brown', 1299.00, 10, 'Comfortable cargo shorts', 'Casual'),
('Purple Party Shirt', 'Men', 'Purple', 1599.00, 2, 'Stylish purple party wear', 'Modern'),
('Navy Blue Hoodie', 'Men', 'Blue', 1799.00, 12, 'Cozy navy hoodie', 'Casual'),
('Black Track Pants', 'Men', 'Black', 1199.00, 4, 'Athletic track pants', 'Sports'),
('Olive Green Cargo Pants', 'Men', 'Green', 1899.00, 4, 'Utility cargo pants', 'Casual'),
('Maroon Casual Shirt', 'Men', 'Maroon', 1099.00, 2, 'Rich maroon shirt', 'Casual'),

('Sky Blue Oxford Shirt', 'Men', 'Blue', 1399.00, 2, 'Classic oxford weave shirt', 'Formal'),
('Cream Linen Trousers', 'Men', 'Cream', 1799.00, 4, 'Light linen trousers', 'Casual'),
('Black V-Neck T-Shirt', 'Men', 'Black', 649.00, 1, 'Basic v-neck tee', 'Casual'),
('Grey Formal Suit Pants', 'Men', 'Grey', 2199.00, 4, 'Tailored suit pants', 'Formal'),
('Yellow Graphic T-Shirt', 'Men', 'Yellow', 799.00, 1, 'Cool graphic print tee', 'Casual'),
('Indigo Denim Jeans', 'Men', 'Blue', 2099.00, 3, 'Classic indigo denim', 'Casual'),
('Black Bomber Jacket', 'Men', 'Black', 3499.00, 7, 'Stylish bomber jacket', 'Modern'),
('White Tank Top', 'Men', 'White', 499.00, 1, 'Basic white tank', 'Casual'),
('Brown Leather Belt Trousers', 'Men', 'Brown', 1899.00, 4, 'Professional brown trousers', 'Formal'),
('Orange Sports T-Shirt', 'Men', 'Orange', 899.00, 1, 'Moisture-wicking sports tee', 'Sports'),

-- Women's Wear
('Black Evening Dress', 'Women', 'Black', 2999.00, 5, 'Elegant black evening dress', 'Formal'),
('Red Party Dress', 'Women', 'Red', 2499.00, 5, 'Stunning red party dress', 'Modern'),
('Blue Denim Jeans', 'Women', 'Blue', 1799.00, 3, 'Classic blue denim jeans', 'Casual'),
('White Cotton T-Shirt', 'Women', 'White', 599.00, 1, 'Basic white cotton tee', 'Casual'),
('Pink Floral Dress', 'Women', 'Pink', 1999.00, 5, 'Beautiful floral print dress', 'Casual'),
('Black Pencil Skirt', 'Women', 'Black', 1299.00, 6, 'Professional pencil skirt', 'Formal'),
('Purple Silk Saree', 'Women', 'Purple', 3999.00, 8, 'Traditional silk saree', 'Traditional'),
('Green Casual Shirt', 'Women', 'Green', 899.00, 2, 'Comfortable casual shirt', 'Casual'),
('Navy Blue Blazer', 'Women', 'Blue', 3499.00, 11, 'Professional navy blazer', 'Formal'),
('Yellow Summer Dress', 'Women', 'Yellow', 1799.00, 5, 'Bright summer dress', 'Casual'),

('Maroon Velvet Dress', 'Women', 'Maroon', 3299.00, 5, 'Luxurious velvet dress', 'Formal'),
('White Linen Shirt', 'Women', 'White', 1199.00, 2, 'Cool linen shirt', 'Casual'),
('Black Leather Jacket', 'Women', 'Black', 4499.00, 7, 'Edgy leather jacket', 'Modern'),
('Coral Maxi Dress', 'Women', 'Coral', 2199.00, 5, 'Flowing maxi dress', 'Casual'),
('Grey Formal Trousers', 'Women', 'Grey', 1599.00, 4, 'Tailored formal trousers', 'Formal'),
('Turquoise Crop Top', 'Women', 'Turquoise', 799.00, 1, 'Trendy crop top', 'Modern'),
('Beige Palazzo Pants', 'Women', 'Beige', 1499.00, 4, 'Comfortable palazzo pants', 'Casual'),
('Red Silk Saree', 'Women', 'Red', 4499.00, 8, 'Bridal red silk saree', 'Traditional'),
('Lavender Kurta', 'Women', 'Lavender', 1899.00, 9, 'Ethnic lavender kurta', 'Traditional'),
('Mint Green Shorts', 'Women', 'Green', 999.00, 10, 'Cool mint shorts', 'Casual'),

('Black Cocktail Dress', 'Women', 'Black', 3499.00, 5, 'Sophisticated cocktail dress', 'Formal'),
('Denim Blue Jacket', 'Women', 'Blue', 2299.00, 7, 'Classic denim jacket', 'Casual'),
('Champagne Evening Gown', 'Women', 'Champagne', 5999.00, 5, 'Luxury evening gown', 'Formal'),
('Olive Green Cargo Pants', 'Women', 'Green', 1699.00, 4, 'Trendy cargo pants', 'Casual'),
('Baby Pink Top', 'Women', 'Pink', 699.00, 1, 'Cute pink top', 'Casual'),
('Navy Blue Jeans', 'Women', 'Blue', 1899.00, 3, 'Dark navy jeans', 'Casual'),
('Burgundy Wrap Dress', 'Women', 'Burgundy', 2799.00, 5, 'Elegant wrap dress', 'Modern'),
('White Blazer', 'Women', 'White', 3299.00, 11, 'Crisp white blazer', 'Formal'),
('Peach Anarkali Suit', 'Women', 'Peach', 3999.00, 9, 'Traditional anarkali', 'Traditional'),
('Black Yoga Pants', 'Women', 'Black', 1299.00, 4, 'Stretchy yoga pants', 'Sports'),

('Emerald Green Dress', 'Women', 'Green', 2999.00, 5, 'Vibrant green dress', 'Party'),
('Grey Hoodie', 'Women', 'Grey', 1599.00, 12, 'Cozy grey hoodie', 'Casual'),
('Royal Blue Saree', 'Women', 'Blue', 4299.00, 8, 'Regal blue saree', 'Traditional'),
('Mustard Yellow Skirt', 'Women', 'Yellow', 1399.00, 6, 'Trendy mustard skirt', 'Casual'),
('White Formal Shirt', 'Women', 'White', 1299.00, 2, 'Professional white shirt', 'Formal'),

-- Kids Wear
('Blue Cartoon T-Shirt', 'Kids', 'Blue', 499.00, 1, 'Fun cartoon print tee', 'Casual'),
('Pink Princess Dress', 'Kids', 'Pink', 899.00, 5, 'Adorable princess dress', 'Party'),
('Black School Trousers', 'Kids', 'Black', 699.00, 4, 'School uniform trousers', 'Formal'),
('Red Hoodie', 'Kids', 'Red', 999.00, 12, 'Warm red hoodie', 'Casual'),
('Yellow Shorts', 'Kids', 'Yellow', 599.00, 10, 'Bright yellow shorts', 'Casual'),
('White Shirt', 'Kids', 'White', 699.00, 2, 'School white shirt', 'Formal'),
('Green Cargo Pants', 'Kids', 'Green', 799.00, 4, 'Adventure cargo pants', 'Casual'),
('Purple Party Dress', 'Kids', 'Purple', 1299.00, 5, 'Special occasion dress', 'Party'),
('Blue Denim Jacket', 'Kids', 'Blue', 1499.00, 7, 'Cool denim jacket', 'Casual'),
('Orange Sports Jersey', 'Kids', 'Orange', 699.00, 1, 'Active sports jersey', 'Sports'),

('Navy Blue School Blazer', 'Kids', 'Blue', 1899.00, 11, 'Formal school blazer', 'Formal'),
('Rainbow Graphic Tee', 'Kids', 'Multi', 599.00, 1, 'Colorful graphic tee', 'Casual'),
('Black Track Pants', 'Kids', 'Black', 799.00, 4, 'Athletic track pants', 'Sports'),
('Pink Tutu Dress', 'Kids', 'Pink', 1199.00, 5, 'Ballet tutu dress', 'Party'),
('Grey Sweatshirt', 'Kids', 'Grey', 899.00, 12, 'Comfortable sweatshirt', 'Casual'),
('Khaki Shorts', 'Kids', 'Khaki', 649.00, 10, 'Casual khaki shorts', 'Casual'),
('White Polo Shirt', 'Kids', 'White', 799.00, 2, 'Smart polo shirt', 'Casual'),
('Red Checkered Shirt', 'Kids', 'Red', 849.00, 2, 'Cute checkered shirt', 'Casual'),
('Blue Jeans', 'Kids', 'Blue', 999.00, 3, 'Durable denim jeans', 'Casual'),
('Green Dinosaur T-Shirt', 'Kids', 'Green', 599.00, 1, 'Fun dinosaur print', 'Casual'),

-- More Men's Fashion
('Charcoal Turtleneck', 'Men', 'Charcoal', 1899.00, 1, 'Sophisticated turtleneck', 'Modern'),
('Wine Red Blazer', 'Men', 'Wine', 4299.00, 11, 'Premium wine blazer', 'Formal'),
('Stone Washed Jeans', 'Men', 'Blue', 1999.00, 3, 'Vintage stone wash', 'Casual'),
('Emerald Green Polo', 'Men', 'Green', 1099.00, 2, 'Vibrant polo shirt', 'Casual'),
('Midnight Blue Suit Jacket', 'Men', 'Blue', 5999.00, 11, 'Luxury suit jacket', 'Formal'),
('Tan Chino Shorts', 'Men', 'Tan', 1299.00, 10, 'Summer chino shorts', 'Casual'),
('Black Turtleneck Sweater', 'Men', 'Black', 2199.00, 1, 'Classic turtleneck', 'Modern'),
('Grey Workout Tank', 'Men', 'Grey', 699.00, 1, 'Athletic tank top', 'Sports'),
('Rust Orange Casual Shirt', 'Men', 'Orange', 1299.00, 2, 'Autumn rust shirt', 'Casual'),
('Pearl White Blazer', 'Men', 'White', 4799.00, 11, 'Elegant white blazer', 'Formal'),

-- More Women's Fashion
('Rose Gold Evening Dress', 'Women', 'Rose Gold', 4999.00, 5, 'Glamorous evening dress', 'Formal'),
('Denim Blue Jumpsuit', 'Women', 'Blue', 2499.00, 5, 'Trendy denim jumpsuit', 'Casual'),
('Crimson Silk Blouse', 'Women', 'Red', 1899.00, 2, 'Luxurious silk blouse', 'Formal'),
('Teal Maxi Skirt', 'Women', 'Teal', 1699.00, 6, 'Flowing maxi skirt', 'Casual'),
('Ivory Lace Dress', 'Women', 'Ivory', 3799.00, 5, 'Romantic lace dress', 'Formal'),
('Sapphire Blue Saree', 'Women', 'Blue', 4999.00, 8, 'Stunning sapphire saree', 'Traditional'),
('Charcoal Grey Pants', 'Women', 'Grey', 1799.00, 4, 'Professional grey pants', 'Formal'),
('Blush Pink Cardigan', 'Women', 'Pink', 1499.00, 7, 'Soft pink cardigan', 'Casual'),
('Forest Green Kurta', 'Women', 'Green', 2199.00, 9, 'Ethnic forest kurta', 'Traditional'),
('Silver Sequin Top', 'Women', 'Silver', 1999.00, 1, 'Party sequin top', 'Party');

-- Product Images (sample - 2 images per product)
-- For simplicity, using placeholder URLs. Replace with actual image URLs
INSERT INTO product_images (product_id, image_url) 
SELECT id, CONCAT('https://example.com/images/product_', id, '_1.jpg') FROM products;

INSERT INTO product_images (product_id, image_url) 
SELECT id, CONCAT('https://example.com/images/product_', id, '_2.jpg') FROM products;

-- Product Sizes (Men's clothing)
INSERT INTO product_sizes (product_id, size_id)
SELECT p.id, s.id FROM products p, sizes s 
WHERE p.gender = 'Men' AND p.category_id IN (1,2,7,11,12) AND s.size_name IN ('S','M','L','XL','XXL');

INSERT INTO product_sizes (product_id, size_id)
SELECT p.id, s.id FROM products p, sizes s 
WHERE p.gender = 'Men' AND p.category_id IN (3,4,10) AND s.size_name IN ('28','30','32','34','36','38');

-- Product Sizes (Women's clothing)
INSERT INTO product_sizes (product_id, size_id)
SELECT p.id, s.id FROM products p, sizes s 
WHERE p.gender = 'Women' AND p.category_id IN (1,2,5,7,11) AND s.size_name IN ('XS','S','M','L','XL');

INSERT INTO product_sizes (product_id, size_id)
SELECT p.id, s.id FROM products p, sizes s 
WHERE p.gender = 'Women' AND p.category_id IN (3,4,6) AND s.size_name IN ('28','30','32','34','36');

-- Product Sizes (Kids clothing)
INSERT INTO product_sizes (product_id, size_id)
SELECT p.id, s.id FROM products p, sizes s 
WHERE p.gender = 'Kids' AND s.size_name IN ('S','M','L');

-- Product Occasions
-- Casual items
INSERT INTO product_occasions (product_id, occasion_id)
SELECT p.id, o.id FROM products p, occasions o
WHERE p.style = 'Casual' AND o.name = 'Casual';

-- Formal items
INSERT INTO product_occasions (product_id, occasion_id)
SELECT p.id, o.id FROM products p, occasions o
WHERE p.style = 'Formal' AND o.name IN ('Formal', 'Office', 'Wedding');

-- Party items
INSERT INTO product_occasions (product_id, occasion_id)
SELECT p.id, o.id FROM products p, occasions o
WHERE p.name LIKE '%Party%' AND o.name = 'Party';

-- Traditional items
INSERT INTO product_occasions (product_id, occasion_id)
SELECT p.id, o.id FROM products p, occasions o
WHERE p.category_id IN (8,9) AND o.name IN ('Wedding', 'Traditional');

-- Sports items
INSERT INTO product_occasions (product_id, occasion_id)
SELECT p.id, o.id FROM products p, occasions o
WHERE p.style = 'Sports' AND o.name = 'Sports';

-- Modern/Party items
INSERT INTO product_occasions (product_id, occasion_id)
SELECT p.id, o.id FROM products p, occasions o
WHERE p.style = 'Modern' AND o.name = 'Party';
