# 📰 NewsReader App  
A lightweight Flutter app to **save**, **edit**, **view**, and **delete** news locally using **Hive** — no internet required.  
Think of it as your personal pocket newspaper editor.

---

## ✨ Features

- Add custom news articles  
- Edit news anytime  
- Delete news (because not every story deserves to stay 💀)  
- Local storage using Hive (works offline)  
- Smooth UI with clean navigation

---

## 📂 Folder Structure

## 📂 lib

- `main.dart`                   → App entry point
- `hive_init.dart`              → Initializes Hive database

### 📁 models
- `news_model.dart`             → News data structure
- `news_model.g.dart`           → Auto-generated Hive adapter

### 📁 services
- `news_service.dart`           → CRUD operations for news

### 📁 screens
- `home_screen.dart`            → Displays the list of all news
- `add_news_screen.dart`        → Screen to add new news
- `edit_news_screen.dart`       → Screen to update existing news
- `view_news_screen.dart`       → Expanded view of selected news

### 📁 widgets
- `news_tile.dart`              → Reusable UI component for displaying news cards



