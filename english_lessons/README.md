# 🇬🇧 EnglishPro — Flutter App

Ứng dụng học tiếng Anh trực tuyến với danh sách bài học đẹp mắt, hỗ trợ dark mode và tìm kiếm.

---

## 📁 Cấu trúc Project

```
english_lessons/
├── lib/
│   ├── main.dart                      # Entry point
│   ├── models/
│   │   └── lesson.dart                # Model + Mock data (6 bài học)
│   ├── screens/
│   │   ├── lesson_list_screen.dart    # Màn hình danh sách
│   │   └── lesson_detail_screen.dart  # Màn hình chi tiết
│   ├── widgets/
│   │   ├── lesson_card.dart           # Card bài học
│   │   ├── search_bar_widget.dart     # Thanh tìm kiếm
│   │   └── stats_header.dart          # Header thống kê
│   └── utils/
│       └── app_theme.dart             # Light + Dark theme
├── pubspec.yaml
└── README.md
```

---

## 🚀 Cách chạy

### Yêu cầu
- Flutter SDK >= 3.0.0
- Dart >= 3.0.0

### Bước 1: Clone hoặc copy project
```bash
cd english_lessons
```

### Bước 2: Cài dependencies
```bash
flutter pub get
```

### Bước 3: Chạy app
```bash
# Android / iOS emulator
flutter run

# Web
flutter run -d chrome

# Kiểm tra device
flutter devices
```

---

## ✨ Tính năng

| Tính năng | Mô tả |
|---|---|
| 📋 Danh sách bài học | ListView đẹp với Card, thumbnail, badges |
| 🔍 Tìm kiếm | Search real-time theo tên, mô tả, category, level |
| 📖 Chi tiết bài học | Nội dung đầy đủ với markdown-like formatting |
| 🌗 Dark Mode | Toggle light/dark mode ngay trên AppBar |
| ✨ Animations | Slide + Fade khi chuyển trang, staggered list animation |
| 🏷️ Categories | Speaking, Grammar, Vocabulary, Writing, Listening |
| 🎯 Levels | Beginner (xanh), Intermediate (vàng), Advanced (đỏ) |

---

## 📦 Dependencies

```yaml
cached_network_image: ^3.3.1   # Cache ảnh từ mạng
google_fonts: ^6.1.0           # Font Plus Jakarta Sans
```

---

## 📱 Screenshots

- **List Screen**: SliverAppBar đẹp, search bar, card với thumbnail
- **Detail Screen**: Hero image, meta chips, formatted content, action buttons
- **Dark Mode**: Toàn bộ UI hỗ trợ dark theme

---

## 🗂️ Mock Data

6 bài học hardcode:
1. **Greetings & Introductions** — Speaking / Beginner
2. **Present Simple Tense** — Grammar / Beginner  
3. **Travel English Essentials** — Vocabulary / Intermediate
4. **Business Email Writing** — Writing / Intermediate
5. **Idioms in Daily Conversation** — Speaking / Advanced
6. **Listening Skills: News English** — Listening / Intermediate
