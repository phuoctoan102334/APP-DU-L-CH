# Traveler App - Flutter Project

## Cấu trúc project

```
traveler_app/
├── pubspec.yaml
├── lib/
│   ├── main.dart
│   ├── core/
│   │   ├── constants/
│   │   │   └── app_colors.dart
│   │   └── widgets/
│   │       └── auth_header.dart
│   └── screens/
│       ├── main_screen.dart
│       ├── auth/
│       │   ├── login.dart
│       │   ├── sign_up_step1.dart
│       │   ├── sign_up_step2.dart
│       │   └── sign_up_step3.dart
│       ├── chat/
│       │   ├── chat_screen.dart
│       │   ├── chat_detail_screen.dart
│       │   └── widgets/
│       │       ├── chat_bubble.dart
│       │       └── chat_tile.dart
│       ├── explore/
│       │   ├── explore_screen.dart
│       │   └── widgets/
│       │       ├── explore_header.dart
│       │       ├── featured_tours_section.dart
│       │       ├── finding_guide_section.dart
│       │       ├── guides_grid_section.dart
│       │       ├── top_experiences_section.dart
│       │       └── travel_news_section.dart
│       ├── mytrips/
│       │   ├── my_trips_current.dart
│       │   ├── tabs/
│       │   │   ├── current_trips_tab.dart
│       │   │   ├── next_trips_tab.dart
│       │   │   ├── past_trips_tab.dart
│       │   │   └── wish_list_tab.dart
│       │   └── widgets/
│       │       ├── trip_card.dart
│       │       └── trip_list_base.dart
│       ├── notifications/
│       │   ├── notifications_screen.dart
│       │   └── widgets/
│       │       └── notification_tile.dart
│       └── profile/
│           ├── profile_setting.dart
│           ├── edit_profile.dart
│           └── profile_add_photo.dart
└── img/          <-- THÊM THƯ MỤC NÀY VÀO ĐÂY
    ├── avatar/
    ├── icon/
    ├── scene/
    └── (tất cả ảnh .png)
```

## Cách chạy

### Bước 1: Thêm thư mục img
- Copy toàn bộ thư mục `img/` vào trong thư mục `traveler_app/`

### Bước 2: Mở terminal trong VS Code
```bash
cd traveler_app
```

### Bước 3: Cài dependencies
```bash
flutter pub get
```

### Bước 4: Kiểm tra thiết bị
```bash
flutter devices
```

### Bước 5: Chạy app
```bash
flutter run
```

## Lưu ý
- Cần Flutter SDK >= 3.0.0
- Kết nối điện thoại hoặc mở emulator trước khi chạy `flutter run`
