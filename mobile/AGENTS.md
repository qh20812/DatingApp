# AGENTS.md — mobile (Flutter)

Áp dụng cùng luật ở `../AGENTS.md`. File này chỉ ghi quy ước riêng của app Flutter.

## Phiên bản & nền tảng

- Flutter 3.50.1 stable, Dart 3.14.0. `pubspec.yaml` khai báo `sdk: ^3.14.0`.
- Chỉ có Android (`android/`). Không thêm nền tảng khác nếu chưa có yêu cầu.
- Import UI: `package:material_ui/material_ui.dart` (theo template hiện tại). Không trộn với `package:flutter/material.dart` trong cùng project.
- Dart 3.14 dùng được dot-shorthand cho enum/constructor (ví dụ `colorScheme: .fromSeed(...)`); ưu tiên cú pháp hiện có trong file.

## Cấu trúc

```
lib/
├── main.dart          # entrypoint, chỉ dựng app + router
├── app/               # router, cấu hình
├── design/            # tokens.dart (SINH TỰ ĐỘNG, không sửa tay) + app_theme.dart + widgets/ (glass primitives)
├── features/<name>/   # mỗi feature: screen, widget, state, repository
├── core/              # http client, storage, result types
└── api/               # client sinh từ contracts/openapi.yaml (không sửa tay)
```

- Không để logic gọi API trong widget; đặt ở repository/service.
- Đặt tên theo domain trong `GLOSSARY.md` (match, conversation, preference…), không dùng từ đồng nghĩa tuỳ hứng.
- Style: dùng `Theme.of(context)` + `AppTheme` và token trong `lib/design/tokens.dart` (không hardcode màu rời rạc, không thêm styling framework/CSS package). Phong cách **glass iOS** (ADR 0008): dùng primitive trong `lib/design/widgets/` (`AppBackground`, `GlassContainer`, `GlassCard`, `GlassButton`, `GlassTextField`, `GlassNavBar`, `GlassTabBar`, `showGlassModal`/`showGlassSheet`); fallback surface đặc khi `solid: true`/high contrast; tôn trọng reduced motion. Đổi token: sửa `design/tokens.json` ở gốc repo rồi chạy `node design/build-tokens.mjs`; không sửa tay `lib/design/tokens.dart`.

## Kiểm tra

```powershell
cd mobile
flutter pub get
flutter analyze          # phải sạch trước khi commit
flutter test
flutter run              # thiết bị/emulator Android
```

- Test đặt trong `test/`, theo feature: `test/features/<name>/...`.
- Widget test cho luồng UI quan trọng; unit test cho logic repository/state.

## Lưu ý

- Không commit `build/`, `.dart_tool/`, `local.properties`, `key.properties`, `*.jks`.
- API base URL đọc từ `--dart-define`, không hardcode IP máy dev.
- Chưa có state management/networking: chốt bằng ADR trước khi thêm package lớn (riverpod/bloc/dio…).
