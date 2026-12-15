# DatingApp

Monorepo cho DatingApp: API Go, mobile Flutter Android (client người dùng), web Next.js (landing page + web admin) và contract OpenAPI chung.

## Thành phần

| Thư mục | Stack | Lệnh |
| --- | --- | --- |
| `server/` | Go 1.26.3 + Gin 1.12 | `cd server; go run .` → http://localhost:8080/health |
| `web/` | Next.js 16.5.1 + React 19.3 + CSS thuần/CSS Modules | `cd web; pnpm dev` → http://localhost:3000 (landing page + web admin) |
| `mobile/` | Flutter 3.50.1 (Android) + `material_ui` | `cd mobile; flutter run` (client người dùng) |
| `design/` | Design tokens dùng chung (JSON + script Node) | `node design/build-tokens.mjs` |
| `contracts/` | OpenAPI 3.1 | nguồn sự thật của User API (mobile) + Admin API (web admin) + mô tả WebSocket |
| `docs/` | ADR + tài liệu | xem `docs/README.md` |

## Nguyên tắc

1. **Contract-first**: sửa `contracts/openapi.yaml` trước khi sửa server hoặc client.
2. **Web = landing page + admin console**: người dùng thường chỉ dùng mobile Android; landing page không gọi API, web admin dùng Admin API (xem [ADR 0004](docs/adr/0004-web-landing-va-admin.md)).
3. **Một feature = một PR**: branch protection bật trên `main`, không force push.
4. **CI theo path**: chỉ job bị ảnh hưởng chạy (`server/**`, `web/**`, `mobile/**`, `contracts/**`).
5. **Giao diện**: không dùng Tailwind/CSS-in-JS; web dùng CSS thuần + CSS Modules, mobile dùng Flutter `ThemeData`; phong cách **glass iOS** (kính mờ 3 cấp, nền pastel gradient tĩnh, bo góc lớn/pill, motion nhẹ, fallback reduced transparency) dùng primitive chung cho web + mobile; design tokens ở `design/tokens.json`, sinh CSS/Dart bằng script (xem [ADR 0007](docs/adr/0007-css-va-design-tokens.md), [ADR 0008](docs/adr/0008-glass-ios.md)).
6. **Quy ước agent**: xem `AGENTS.md` (gốc), `web/AGENTS.md` (Next 16), `mobile/AGENTS.md` (Flutter).

## Bắt đầu

```powershell
git clone https://github.com/qh20812/DatingApp.git
cd DatingApp

cd server; go run .                 # API (cần MongoDB local đang chạy)
cd web; pnpm install; pnpm dev      # landing page + web admin
cd mobile; flutter pub get; flutter run
```

Đổi design token: sửa `design/tokens.json` rồi chạy `node design/build-tokens.mjs` từ gốc repo.

## Kiểm tra

```powershell
cd server; go vet ./...; go build ./...; go test ./...
cd web; pnpm lint; pnpm build
cd mobile; flutter analyze; flutter test
```

## Tài liệu domain

- [GLOSSARY.md](GLOSSARY.md) — thuật ngữ domain chuẩn (Account, Profile, Swipe, Match, Block, Report, Admin, Suspension…)
- [docs/adr/](docs/adr/) — các quyết định kiến trúc

## Quyết định kiến trúc

- [ADR 0001 — Monorepo](docs/adr/0001-monorepo.md)
- [ADR 0002 — Contract-first với OpenAPI](docs/adr/0002-contract-first.md)
- [ADR 0003 — MongoDB làm tầng dữ liệu](docs/adr/0003-mongodb.md)
- [ADR 0004 — Web là landing page và khu làm việc của Admin](docs/adr/0004-web-landing-va-admin.md)
- [ADR 0005 — WebSocket cho realtime ngay từ v1](docs/adr/0005-websocket-realtime.md)
- [ADR 0006 — Cloudinary lưu trữ Photo qua server](docs/adr/0006-cloudinary-photo.md)
- [ADR 0007 — Không dùng Tailwind; CSS thuần, CSS Modules và design tokens dùng chung](docs/adr/0007-css-va-design-tokens.md)
- [ADR 0008 — Ngôn ngữ giao diện glass iOS dùng chung web và mobile](docs/adr/0008-glass-ios.md)
