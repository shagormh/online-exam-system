# Online Exam System

একটি আধুনিক এবং ব্যবহারকারী-বান্ধব অনলাইন পরীক্ষা ব্যবস্থাপনা প্ল্যাটফর্ম যা শিক্ষার্থীদের যেকোনো জায়গা থেকে পরীক্ষায় অংশগ্রহণ করার সুবিধা প্রদান করে।

## প্রকল্পের বৈশিষ্ট্য

- 🔐 **নিরাপদ প্রমাণীকরণ**: শিক্ষার্থী এবং প্রশাসক লগইন সিস্টেম
- 📝 **পরীক্ষা ইন্টারফেস**: সহজ এবং ইন্টারঅ্যাক্টিভ পরীক্ষা গ্রহণের অভিজ্ঞতা
- 📊 **শিক্ষার্থী ড্যাশবোর্ড**: পরীক্ষার ফলাফল এবং অগ্রগতি ট্র্যাকিং
- 🎨 **সুন্দর UI/UX**: আধুনিক এবং প্রতিক্রিয়াশীল ডিজাইন
- 📱 **ক্রস-প্ল্যাটফর্ম**: iOS, Android, Web, Linux এবং Windows সমর্থন

## প্রযুক্তি স্ট্যাক

- **ফ্রেমওয়ার্ক**: Flutter
- **প্রোগ্রামিং ভাষা**: Dart
- **আর্কিটেকচার**: Clean Architecture মডেল অনুসরণ করে

## প্রকল্পের কাঠামো

```
lib/
├── main.dart                 # অ্যাপ্লিকেশনের মূল এন্ট্রি পয়েন্ট
├── core/
│   └── app_export.dart      # কোর এক্সপোর্ট
├── presentation/
│   ├── authentication_screen/  # লগইন এবং রেজিস্ট্রেশন
│   ├── exam_interface_screen/  # পরীক্ষা ইন্টারফেস
│   ├── student_dashboard/      # শিক্ষার্থী ড্যাশবোর্ড
├── routes/
│   └── app_routes.dart       # অ্যাপ্লিকেশন রুটিং
├── theme/
│   └── app_theme.dart        # থিম কনফিগারেশন
└── widgets/
    ├── custom_bottom_bar.dart      # কাস্টম বটম নেভিগেশন বার
    ├── custom_error_widget.dart    # ত্রুটি প্রদর্শন উইজেট
    ├── custom_icon_widget.dart     # কাস্টম আইকন উইজেট
    └── custom_image_widget.dart    # কাস্টম ইমেজ উইজেট
```

## শুরু করুন

### প্রয়োজনীয়তা

- Flutter SDK (সর্বশেষ সংস্করণ)
- Dart SDK
- Android Studio / Xcode (iOS ডেভেলপমেন্টের জন্য)
- Visual Studio Code বা অন্য কোন এডিটর

### ইনস্টলেশন

1. **রিপোজিটরি ক্লোন করুন**
```bash
git clone https://github.com/shagormh/online-exam-system.git
cd online-exam-system
```

2. **ডিপেন্ডেন্সি ইনস্টল করুন**
```bash
flutter pub get
```

3. **অ্যাপ্লিকেশন চালান**
```bash
flutter run -d <device_id>
```

### বিভিন্ন ডিভাইসে চালান

```bash
# Android এমুলেটরে
flutter run -d emulator-5554

# iOS সিমুলেটরে
flutter run -d ios

# ওয়েবে
flutter run -d chrome

# Linux এ
flutter run -d linux

# Windows এ
flutter run -d windows
```

## ব্যবহার

1. অ্যাপ্লিকেশন খুলুন
2. শিক্ষার্থী অ্যাকাউন্টে লগইন করুন
3. উপলব্ধ পরীক্ষাগুলি দেখুন
4. পরীক্ষা শুরু করুন এবং প্রশ্নের উত্তর দিন
5. পরীক্ষা জমা দিন এবং ফলাফল দেখুন

## ডেভেলপমেন্ট

### বিল্ড করুন

```bash
# Debug বিল্ড
flutter build apk --debug

# Release বিল্ড
flutter build apk --release

# iOS বিল্ড
flutter build ios --release

# ওয়েব বিল্ড
flutter build web
```

### কোড ফরম্যাটিং

```bash
flutter format lib/
```

### লিন্টিং

```bash
flutter analyze
```

## অবদান

এই প্রকল্পে অবদান রাখতে স্বাগতম! যেকোনো উন্নতি বা বাগ ফিক্সের জন্য পুল রিকোয়েস্ট পাঠান।

## লাইসেন্স

এই প্রকল্যটি MIT লাইসেন্স অনুযায়ী লাইসেন্সপ্রাপ্ত।

## যোগাযোগ

প্রশ্ন বা পরামর্শের জন্য:
- GitHub: [@shagormh](https://github.com/shagormh)
- ইমেইল: [আপনার ইমেইল]

## অতিরিক্ত সম্পদ

- [Flutter অফিসিয়াল ডকুমেন্টেশন](https://docs.flutter.dev/)
- [Dart ভাষা গাইড](https://dart.dev/guides)
- [Flutter কমিউনিটি](https://flutter.dev/community)
