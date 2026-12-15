# Tài liệu dự án

| Đường dẫn | Nội dung |
| --- | --- |
| `contracts/openapi.yaml` | Nguồn sự thật của API: User API cho mobile Android + Admin API cho web admin (tag `admin`, security `adminAuth`) + mô tả WebSocket (`x-websocket`); landing page không gọi API |
| `design/tokens.json` | Nguồn duy nhất của design tokens (color palette/semantic, glass thin/regular/thick, space, font, radius, shadow, motion) dùng chung cho web và mobile |
| `docs/adr/` | Architecture Decision Records (một quyết định một file) |
| `GLOSSARY.md` (gốc repo) | Thuật ngữ domain, do skill `grill-with-docs` / `domain-modeling` duy trì |
| `docs/next16-notes.md` | Khác biệt API của Next.js 16 so với kiến thức cũ (sẽ tạo trước khi code web) |
| `.specify/specs/` | Spec, plan, tasks của từng feature |

## Vai trò các app

- **Mobile Android (`mobile/`)**: client người dùng duy nhất — auth, hồ sơ, Discover, Swipe, Match, chat realtime, an toàn. Style bằng Flutter `ThemeData`/`Theme.of(context)` và token Dart sinh từ `design/tokens.json`; phong cách glass iOS dùng primitive trong `lib/design/widgets/`.
- **Server (`server/`)**: Go API cho mobile và Admin API cho web admin; realtime qua WebSocket; lưu MongoDB local (ADR 0003), Photo qua Cloudinary (ADR 0006).
- **Web (`web/`)**: landing page tĩnh giới thiệu + link tải app cho người dùng, và web admin cho Moderator/Super admin (Report, tra cứu Account/Profile, Suspend/Unsuspend, quản lý Admin) — xem ADR 0004. Style bằng CSS thuần + CSS Modules + CSS custom properties sinh từ `design/tokens.json`, không dùng Tailwind (ADR 0007); phong cách glass iOS dùng primitive trong `web/src/components/` (ADR 0008).

## Quy ước

- **Contract-first**: sửa `contracts/openapi.yaml` trước, rồi mới sửa server/client. Client sinh từ contract (Dart cho mobile, TS cho web admin), không viết tay; landing page không dùng contract/codegen. **Codegen chưa được thiết lập** (TODO).
- **Giao diện**: không dùng Tailwind/CSS-in-JS/styling framework ngoài. Web dùng CSS thuần + CSS Modules đặt cạnh component/page (class camelCase, inline style chỉ cho giá trị động); mobile dùng `Theme.of(context)` + token. Phong cách **glass iOS** (ADR 0008): 3 cấp kính thin/regular/thick, admin dùng thick giảm kính, `AppBackground` pastel tĩnh dùng chung, primitive web (`web/src/components/`) và mobile (`mobile/lib/design/widgets/`); luôn có fallback surface đặc/reduced transparency và tôn trọng reduced motion. Sửa `design/tokens.json` rồi chạy `node design/build-tokens.mjs` để sinh `web/src/styles/tokens.css` và `mobile/lib/design/tokens.dart`; không sửa tay hai file sinh.
- **ADR**: mỗi quyết định kiến trúc khó đảo ngược có một file `docs/adr/NNNN-ten-ngan.md`, đánh số tăng dần, không sửa ADR cũ (tạo ADR mới thay thế).
- **Spec**: feature lớn đi qua Spec Kit (`.specify/`), viết tại gốc repo vì một feature thường chạm server + mobile (và web admin nếu liên quan).
- **Hình ảnh**: artefact của Archify nằm trong `.archify/` (đã gitignore), không commit.

## Lệnh thường dùng

```powershell
# server
cd server; go vet ./...; go build ./...; go test ./...; go run .

# web
cd web; pnpm install; pnpm dev; pnpm lint; pnpm build

# mobile
cd mobile; flutter pub get; flutter analyze; flutter test; flutter run

# design tokens (từ gốc repo)
node design/build-tokens.mjs
```

## Định dạng ADR

Xem `docs/adr/0001-monorepo.md` làm mẫu.

## Các quyết định đã ghi

- ADR 0001 — Monorepo
- ADR 0002 — Contract-first với OpenAPI
- ADR 0003 — MongoDB làm tầng dữ liệu
- ADR 0004 — Web là landing page và khu làm việc của Admin
- ADR 0005 — WebSocket cho realtime ngay từ v1
- ADR 0006 — Cloudinary lưu trữ Photo qua server
- ADR 0007 — Không dùng Tailwind; CSS thuần, CSS Modules và design tokens dùng chung
- ADR 0008 — Ngôn ngữ giao diện glass iOS dùng chung web và mobile
