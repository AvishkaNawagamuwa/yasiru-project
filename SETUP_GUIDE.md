# SnapCart AI Chatbot - Setup & Run Guide

## ✅ System Status

**Both servers are running successfully!**

- 🌐 **Frontend (Angular)**: http://localhost:4200/
- ⚙️ **Backend (Spring Boot)**: http://localhost:8080/

---

## 📋 What Was Fixed

### Backend Issues Fixed:
1. ✅ Changed Java version from 21 → 17 (matches your system)
2. ✅ Downgraded Spring Boot from 3.5.6 → 3.2.0 (Java 17 compatible)
3. ✅ Removed old MongoDB entities and repositories
4. ✅ Fixed `javax.validation` → `jakarta.validation`
5. ✅ Configured MySQL connection

### Frontend Issues Fixed:
1. ✅ Removed duplicate HttpClientModule import
2. ✅ Added type annotations for TypeScript
3. ✅ All Angular components compile successfully

---

## 🎯 How to Test the AI Chatbot

1. **Open Browser**: Go to http://localhost:4200/

2. **Click Chat Button**: Bottom-right corner (purple gradient button with 💬)

3. **Try These Commands**:
   ```
   "I need a black shirt for wedding"
   "show me party dresses for women"
   "casual t-shirts for men under 1000"
   "bro I need something for night party black color"
   ```

---

## 🗄️ Database Setup (Important!)

### Current Status:
⚠️ **MySQL connection not yet established** - You need to start MySQL first

### Start MySQL:
```powershell
# Make sure MySQL service is running
# Start XAMPP/WAMP or MySQL service

# Or if using Windows Service:
net start MySQL
```

### Create Database:
```sql
mysql -u root -p12345678
CREATE DATABASE snapcart;
USE snapcart;
```

The application will automatically:
- Create all tables
- Insert 100+ sample products
- Set up relationships

---

## 🚀 How to Run (After Restart)

### Terminal 1 - Backend:
```powershell
cd "d:\yasiru project\yasiru project\snap_cart\Backend\SnapCart"
.\mvnw spring-boot:run -DskipTests
```

### Terminal 2 - Frontend:
```powershell
cd "d:\yasiru project\yasiru project\snap_cart"
npm start
```

---

## 🔧 Technology Stack

### Backend:
- Spring Boot 3.2.0
- Java 17
- MySQL (port 3306)
- Gemini AI API
- JPA/Hibernate

### Frontend:
- Angular 16+
- TypeScript
- Standalone Components
- SCSS

---

## 🌐 API Endpoints

### AI Chatbot:
```
POST http://localhost:8080/api/ai/chat
Body: { "message": "your message here" }
```

### Response Format:
```json
{
  "aiMessage": "AI response text",
  "products": [
    {
      "id": 1,
      "name": "Product Name",
      "price": 1299.00,
      "color": "Black",
      "gender": "Men",
      "category": "Shirt",
      "style": "Formal",
      "imageUrls": ["url1", "url2"],
      "sizes": ["M", "L", "XL"],
      "occasions": ["Wedding", "Formal"]
    }
  ],
  "followUpQuestions": ["gender", "occasion"]
}
```

---

## 🎨 Features

✨ **AI-Powered Understanding**:
- Natural language processing
- Extracts: gender, color, occasion, style, category, budget
- Returns matching products from database

💬 **Chat Interface**:
- Floating chat button
- Beautiful purple gradient design
- Typing indicators
- Product cards with images
- Responsive design

🔍 **Smart Search**:
- Multi-filter product search
- Handles missing information
- Suggests follow-up questions

---

## 📊 Database Structure

**Tables Created**:
- `categories` (T-Shirt, Shirt, Jeans, Dress, etc.)
- `products` (100+ items with prices, colors, styles)
- `product_images` (image URLs for each product)
- `sizes` (XS, S, M, L, XL, XXL, 28-40)
- `product_sizes` (product-size relationships)
- `occasions` (Casual, Party, Wedding, Office, etc.)
- `product_occasions` (product-occasion relationships)

---

## 🔑 Configuration

### Gemini API Key:
```
AIzaSyCE1pOTTcLucAiy23ak8ldSZkdYgJ3mbns
```
Located in: `application.properties`

### MySQL Password:
```
12345678
```

### Ports:
- Frontend: 4200
- Backend: 8080
- MySQL: 3306

---

## 🐛 Troubleshooting

### Backend won't start:
```powershell
# Clean and rebuild
.\mvnw clean install -DskipTests
.\mvnw spring-boot:run
```

### MySQL connection error:
1. Start MySQL service
2. Create database: `CREATE DATABASE snapcart;`
3. Check password is: `12345678`

### Frontend errors:
```powershell
# Reinstall dependencies
npm install
npm start
```

### Port already in use:
```powershell
# Kill process on port 8080
netstat -ano | findstr :8080
taskkill /PID <process_id> /F

# Kill process on port 4200
netstat -ano | findstr :4200
taskkill /PID <process_id> /F
```

---

## 📝 Example Conversation

**User**: "bro I need something for men wedding black color modern look"

**AI Chatbot**: 
- Understands: Gender=Men, Occasion=Wedding, Color=Black, Style=Modern
- Searches database with filters
- Returns matching products
- Shows: "I found 5 products that match your preferences!"
- Displays product cards with images and prices

---

## 🎉 Success Indicators

✅ Backend shows: `Started SnapCartApplication in X seconds`
✅ Frontend shows: `Local: http://localhost:4200/`
✅ Chat button visible on webpage
✅ Can send messages and get AI responses
✅ Products display in chat

---

**Created by GitHub Copilot** 🤖
**Powered by Google Gemini AI** ⚡
