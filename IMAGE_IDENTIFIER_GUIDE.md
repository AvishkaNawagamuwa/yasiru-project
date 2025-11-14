# Image Identification Feature Setup Guide

## Overview
The Image Identification feature allows users to upload fashion images or provide image URLs to get AI-powered style suggestions.

## Features
✨ **Floating Icon Button** (📸) - Positioned above the chatbot icon
✨ **Image Upload** - Users can upload images from their device
✨ **URL Input** - Users can paste image URLs from the internet
✨ **AI Identification** - Detects item type, color, and style
✨ **Fashion Suggestions** - Provides outfit pairing recommendations
✨ **History Tracking** - Saves image identification history

---

## Database Setup

### Step 1: Run the SQL script
Execute the SQL script to create the necessary tables:

```bash
cd Backend/SnapCart
# Connect to your MySQL database and run:
mysql -u root -p snapcart_db < create_image_tables.sql
```

Or manually run the SQL in your MySQL client:
- File: `Backend/SnapCart/create_image_tables.sql`
- Creates: `fashion_suggestions` and `image_history` tables
- Includes sample fashion suggestions data

---

## Backend Configuration

### Optional: OpenAI API Integration
For real AI image recognition, add your OpenAI API key to `application.properties`:

```properties
openai.api.key=your-openai-api-key-here
```

**Note:** If no API key is provided, the system uses a fallback demo mode with random fashion items.

### Required Dependencies (Already in pom.xml)
- Spring Boot Web
- Spring Data JPA
- MySQL Connector
- Jackson (for JSON processing)

---

## How to Use

### 1. Start the Backend
```bash
cd Backend/SnapCart
mvnw spring-boot:run
```

### 2. Start the Frontend
```bash
cd snap_cart
ng serve
```

### 3. Access the Feature
- Open `http://localhost:4200/`
- Look for the **📸 camera icon** (floating button on the right side, above the chatbot)
- Click to open the Image Identifier panel

### 4. Upload or Paste Image
**Option A: Upload Image**
- Click the 📁 folder icon
- Select an image file from your device
- Click 🚀 to send

**Option B: Paste URL**
- Paste an image URL in the text field
- Click 🚀 to send

### 5. Get Suggestions
The AI will:
1. Identify the fashion item (type, color, style)
2. Look up suggestions from the database
3. Return personalized outfit recommendations

---

## API Endpoints

### POST `/api/image/identify`
Identifies fashion items in images and provides suggestions.

**Request Body:**
```json
{
  "imageUrl": "https://example.com/image.jpg",
  "imageData": "base64-encoded-image-string"
}
```

**Response:**
```json
{
  "success": true,
  "detectedType": "shirt",
  "detectedColor": "blue",
  "detectedStyle": "casual",
  "suggestion": "A blue casual shirt looks great with dark jeans and white sneakers...",
  "imageUrl": "https://example.com/image.jpg"
}
```

---

## Testing the Feature

### Test with Sample Image URLs:
1. **Shirt**: `https://example.com/shirt.jpg`
2. **Dress**: `https://example.com/dress.jpg`
3. **Shoes**: `https://example.com/sneakers.jpg`

### Expected Behavior:
- ✅ Icon appears on all pages (floating)
- ✅ Panel opens/closes smoothly
- ✅ Image preview shows after upload
- ✅ Loading indicator during processing
- ✅ Fashion suggestions appear in chat
- ✅ History saved to database

---

## Customization

### Add More Fashion Suggestions
Edit the database table `fashion_suggestions`:

```sql
INSERT INTO fashion_suggestions (item_type, color, style, suggestion) 
VALUES ('shirt', 'green', 'casual', 'Your custom suggestion here...');
```

### Change Icon Position
Edit `image-identify.component.scss`:

```scss
.floating-btn {
  bottom: 100px; // Change this value
  right: 30px;   // Change this value
}
```

### Change Colors/Theme
Edit the gradient colors in `image-identify.component.scss`:

```scss
background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
```

---

## Troubleshooting

### Issue: Icon not showing
- Check that `ImageIdentifyComponent` is imported in `app.component.ts`
- Check browser console for errors

### Issue: Backend error
- Ensure database tables are created
- Check Spring Boot console for errors
- Verify MySQL connection

### Issue: No suggestions returned
- Check that sample data is inserted in `fashion_suggestions` table
- Review backend logs for errors

---

## Architecture

```
Frontend (Angular)
├── ImageIdentifyComponent (floating icon + panel)
└── ImageService (API communication)

Backend (Spring Boot)
├── ImageController (REST endpoints)
├── ImageIdentifyService (AI integration + business logic)
├── FashionSuggestionRepository (database queries)
└── ImageHistoryRepository (history tracking)

Database (MySQL)
├── fashion_suggestions (style recommendations)
└── image_history (user interaction tracking)
```

---

## Future Enhancements
- 🎨 Multiple language support
- 📊 Analytics dashboard for popular styles
- 🛍️ Direct product recommendations from inventory
- 💾 User-specific history and favorites
- 🔄 Outfit combination generator

---

**Enjoy your new Image Identification feature! 📸✨**
