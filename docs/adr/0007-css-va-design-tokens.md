# ADR 0007 — Không dùng Tailwind; CSS thuần, CSS Modules và design tokens dùng chung

- **Trạng thái**: Accepted
- **Ngày**: 2026-12-15
- **Người quyết định**: Huỳnh Ngọc Quí

## Bối cảnh

Web (Next.js 16) được scaffold bằng `create-next-app` nên đang dùng Tailwind 4.3.3 qua loader `@tailwindcss/turbopack` trong `next.config.ts`, `@import "tailwindcss"` trong `globals.css` và class Tailwind trong `layout.tsx`/`page.tsx`. Mobile (Flutter 3.50, `package:material_ui`) không có CSS/Tailwind. Sản phẩm cần giao diện web (landing page + web admin) và mobile Android nhất quán với nhau.

## Quyết định

1. **Web dùng CSS thuần theo chuẩn + CSS Modules**, không dùng Tailwind, không CSS-in-JS, không utility framework. `web/src/styles/globals.css` chứa reset/base và import `tokens.css`; token là CSS custom properties. CSS Module đặt cạnh component/page (`*.module.css`), class đặt tên camelCase; chỉ dùng inline style cho giá trị động.
2. **Gỡ hẳn Tailwind khỏi web**: bỏ `tailwindcss` và `@tailwindcss/turbopack` khỏi `package.json`/lockfile, bỏ rule loader trong `next.config.ts`, bỏ `@import "tailwindcss"`, chuyển `globals.css`/`layout.tsx`/`page.tsx` mẫu sang CSS thuần + CSS Module.
3. **Mobile dùng cơ chế style gốc của Flutter**: `ThemeData`/`Theme.of(context)` cùng `TextStyle`, `BoxDecoration` và `material_ui`; không thêm package CSS/styling ngoài. Có `mobile/lib/design/app_theme.dart` dựng theme từ token; widget không hardcode màu rời rạc.
4. **Design tokens dùng chung**: `design/tokens.json` là nguồn duy nhất gồm color palette + semantic (light, tách khỏi palette để sau này thêm dark), spacing, typography (size/weight/line-height), radius, shadow/elevation. Script Node thuần không dependency `design/build-tokens.mjs` sinh:
   - `web/src/styles/tokens.css` — CSS custom properties (`--color-*`, `--space-*`, `--font-*`, `--radius-*`, `--shadow-*`).
   - `mobile/lib/design/tokens.dart` — `AppColors`, `AppSpacing`, `AppRadius`, `AppTypography`, `AppShadows`.

   Script chạy thủ công khi token đổi (`node design/build-tokens.mjs`); file sinh được commit và không sửa tay.
5. **Typography**: web dùng Geist/Geist Mono qua `next/font` như scaffold hiện tại; mobile dùng font hệ thống Android (Roboto); token chỉ chia sẻ size/weight/line-height, family khai báo riêng theo platform.
6. Giá trị khởi tạo là palette trung tính tạm (có primary/danger/success rõ ràng); màu thương hiệu/typography chi tiết sẽ tinh chỉnh sau.

## Hệ quả

- `web/package.json` và `pnpm-lock.yaml` không còn dependency Tailwind; `next.config.ts` không còn loader CSS tùy chỉnh; web trông chờ CSS Modules/Lightning CSS tích hợp của Next.js 16.
- Mọi thay đổi màu/spacing/typography/radius/shadow phải sửa `design/tokens.json` rồi chạy lại script; không sửa trực tiếp `tokens.css`/`tokens.dart`.
- Theme Flutter hiện chỉ có light; khi thêm dark sẽ mở rộng semantic tokens và sinh thêm biến/theme tương ứng.
- Quy ước đã được cập nhật trong `AGENTS.md`, `README.md`, `docs/README.md`, `mobile/AGENTS.md`; nếu muốn CI bắt file token lệch thì thêm bước kiểm tra `node design/build-tokens.mjs` rồi so diff.

## Phương án đã cân nhắc

- **Giữ Tailwind**: nhanh khi dựng UI nhưng trái yêu cầu dùng CSS và làm khó đồng bộ với Flutter; bị loại.
- **CSS toàn cục + BEM**: đơn giản nhưng dễ xung đột tên class khi web admin lớn dần; CSS Modules an toàn hơn.
- **Sass/SCSS**: thêm dependency trong khi CSS hiện đại (custom properties, nesting) đủ dùng; bị loại.
- **CSS-in-JS**: thêm runtime/build dependency, trái tinh thần CSS thuần; bị loại.
- **Dùng package CSS cho Flutter**: không cần thiết và thêm dependency lạ; `ThemeData` + token Dart là chuẩn của Flutter.
- **Không có script sinh token**: dễ lệch màu/spacing giữa web và mobile; script Node thuần giữ một nguồn sự thật.
