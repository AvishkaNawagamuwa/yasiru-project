-- Create fashion_suggestions table
CREATE TABLE IF NOT EXISTS fashion_suggestions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    item_type VARCHAR(50),
    color VARCHAR(50),
    style VARCHAR(50),
    suggestion VARCHAR(1000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create image_history table
CREATE TABLE IF NOT EXISTS image_history (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    image_url VARCHAR(1000),
    detected_type VARCHAR(50),
    detected_color VARCHAR(50),
    detected_style VARCHAR(50),
    suggestion VARCHAR(1000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample fashion suggestions
INSERT INTO fashion_suggestions (item_type, color, style, suggestion) VALUES
('shirt', 'blue', 'casual', 'A blue casual shirt looks great with dark jeans and white sneakers. Add a brown leather belt for a polished look!'),
('shirt', 'white', 'formal', 'A white formal shirt is a wardrobe essential. Pair it with navy or charcoal dress pants and leather shoes for a professional appearance.'),
('shirt', 'black', 'party', 'A black party shirt is perfect for evening events. Pair it with dark jeans or dress pants and dress shoes. Add a statement watch!'),
('pants', 'blue', 'casual', 'Blue casual pants (jeans) are versatile! Wear them with a white t-shirt and sneakers for a laid-back look, or dress them up with a button-up shirt.'),
('pants', 'black', 'formal', 'Black formal pants are a must-have. Pair them with a crisp white or light blue shirt and leather dress shoes for any professional setting.'),
('pants', 'khaki', 'casual', 'Khaki pants are perfect for smart casual looks. Pair them with a polo shirt or button-up and loafers or boat shoes.'),
('dress', 'red', 'party', 'A red party dress is bold and beautiful! Pair it with black heels and minimal jewelry. A small clutch completes the look perfectly.'),
('dress', 'black', 'formal', 'A black formal dress is timeless. Add elegant heels, a clutch, and simple jewelry for a sophisticated appearance at any event.'),
('dress', 'blue', 'casual', 'A blue casual dress is perfect for day outings. Wear it with sandals or sneakers and a crossbody bag for a relaxed vibe.'),
('shoes', 'white', 'casual', 'White casual sneakers are incredibly versatile! They pair well with jeans, chinos, or even shorts. Keep them clean for the best look.'),
('shoes', 'black', 'formal', 'Black formal shoes are essential for any professional wardrobe. They pair perfectly with suits, dress pants, or formal attire.'),
('shoes', 'brown', 'casual', 'Brown casual shoes work great with jeans, chinos, or khakis. They add a warm, earthy tone to any casual outfit.'),
('jacket', 'blue', 'casual', 'A blue casual jacket (denim or bomber) is a great layering piece. Wear it over a t-shirt with jeans or chinos for an effortless style.'),
('jacket', 'black', 'formal', 'A black formal jacket (blazer or suit jacket) is a wardrobe staple. Pair it with dress pants or jeans for a smart look.'),
('jacket', 'leather', 'party', 'A leather jacket is perfect for adding edge to your outfit. Pair it with dark jeans, a simple shirt, and boots for a cool look.'),
('shoes', 'red', 'party', 'Red party shoes make a bold statement! Pair them with a neutral dress or outfit to let the shoes be the focal point.'),
('dress', 'green', 'casual', 'A green casual dress is fresh and stylish. Pair it with sandals or white sneakers and minimal accessories for a simple look.'),
('shirt', 'red', 'casual', 'A red casual shirt adds a pop of color to your outfit. Pair it with blue jeans or khaki pants and casual shoes.'),
('pants', 'gray', 'formal', 'Gray formal pants are versatile and professional. Pair them with a white, blue, or pink shirt and leather shoes.'),
('jacket', 'gray', 'casual', 'A gray casual jacket is a neutral layering piece. It works well with jeans, chinos, and almost any shirt color.');
