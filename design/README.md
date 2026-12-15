# Design tokens

`tokens.json` là nguồn duy nhất của design tokens dùng chung cho web và mobile
(xem ADR 0007 và ADR 0008): màu palette/semantic, glass (thin/regular/thick),
spacing, typography, radius, shadow, motion.

- Sửa `tokens.json`.
- Chạy từ gốc repo: `node design/build-tokens.mjs`.
- Script sinh ra (không sửa tay):
  - `web/src/styles/tokens.css` — CSS custom properties cho web.
  - `mobile/lib/design/tokens.dart` — Dart constants cho Flutter.

Script chỉ dùng Node built-in, không thêm dependency.
