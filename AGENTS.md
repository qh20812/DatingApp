# AGENTS.md — DatingApp

Monorepo gồm server API Go, mobile Android (client người dùng duy nhất) và web
(landing page + web admin), dùng chung một contract. Luật chung về chọn tuyến công việc nằm ở
`~/.config/opencode/AGENTS.md`; file này chỉ ghi những gì riêng của dự án.

## Bố cục & lệnh

| Thư mục | Stack | Chạy / kiểm tra |
| --- | --- | --- |
| `server/` | Go 1.26.3 + Gin 1.12 | `cd server; go run .` (PORT, mặc định 8080) |
| `web/` | Next.js 16.5.1 + React 19.3 + CSS thuần/CSS Modules, pnpm 11.3.0 / Node 22 — landing page + web admin | `cd web; pnpm dev` (3000) |
| `mobile/` | Flutter 3.50.1 / Dart 3.14, Android-only — client người dùng | `cd mobile; flutter run` |
| `design/` | `tokens.json` + script Node sinh CSS/Dart tokens | `node design/build-tokens.mjs` (từ gốc repo) |
| `contracts/` | OpenAPI 3.1 (`openapi.yaml`) — User API (mobile) + Admin API (web admin) + `x-websocket` | nguồn sự thật của API |
| `docs/` | ADR, ghi chú | xem `docs/README.md` |

Kiểm tra trước commit (PowerShell — dùng `;` giữa các lệnh):

```powershell
cd server; go vet ./...; go build ./...; go test ./...
cd web; pnpm lint; pnpm build          # CI chạy pnpm install --frozen-lockfile
cd mobile; flutter analyze; flutter test
```

- Test đơn lẻ: `cd server; go test ./... -run TestName`; `cd mobile; flutter test test/widget_test.dart`.
- Web **chưa có** test runner (vitest/playwright) — thêm khi bắt đầu viết UI thật (admin console).
- CI (`.github/workflows/ci.yml`) lọc theo path; đổi `contracts/**` kích hoạt cả 3 job.
- Thư mục lệnh phải là `server/`, `web/`, `mobile/` — không có script gốc repo (chỉ có `node design/build-tokens.mjs` từ gốc repo).

## Luật bắt buộc

1. **Contract-first**: mọi thay đổi API bắt đầu ở `contracts/openapi.yaml`. Không sửa server/client theo kiểu ngược lại; PR đổi API mà không đổi `contracts/` sẽ bị từ chối. Đổi tên field là breaking (bump version hoặc giữ field cũ một chu kỳ).
2. **Không viết tay code sinh**: client Dart (mobile) và client TS (web admin) sẽ sinh từ contract; đừng sửa file trong thư mục generated. **Codegen chưa được thiết lập** (TODO trong `docs/README.md`) — hiện chưa có thư mục generated nào, đừng giả định có lệnh sinh client. Tương tự, `web/src/styles/tokens.css` và `mobile/lib/design/tokens.dart` sinh từ `design/tokens.json` — không sửa tay, chạy `node design/build-tokens.mjs` khi đổi token.
3. **Next.js 16 không giống bản trong training data.** Trước khi viết bất kỳ code web nào (landing page hay web admin), đọc `web/node_modules/next/dist/docs/` (package có thể không thấy từ gốc repo). `web/AGENTS.md` do Next sinh và sẽ bị ghi lại — đừng xóa nó khỏi diff. Config đang bật `cacheComponents` và `partialPrefetching` trong `web/next.config.ts`.
4. **Flutter dùng `package:material_ui/material_ui.dart`**, không phải `package:flutter/material.dart`. Giữ nhất quán với code hiện có; đổi thì phải có ADR. Xem thêm `mobile/AGENTS.md` (quy ước riêng của mobile).
5. **Không commit secret**: chỉ `.env.example`. Token, connection string, keystore để ngoài repo.
6. **Không commit artefact**: `node_modules/`, `.next/`, `build/`, `.dart_tool/`, `.archify/`. Đã có `.gitignore`.
7. **Test là điều kiện merge**: endpoint mới cần Go test; hành vi UI cần test Flutter hoặc web; bug fix cần regression test.
8. **Một feature = một PR**; branch protection bật trên `main`, không force push. Quyết định kiến trúc khó đảo ngược ghi ADR mới trong `docs/adr/NNNN-ten-ngan.md`, không sửa ADR cũ.
9. **Giao diện & design tokens**: không dùng Tailwind, không CSS-in-JS, không thêm styling framework. Phong cách **glass iOS** (ADR 0008): nền pastel gradient tĩnh + bề mặt kính 3 cấp thin/regular/thick (admin dùng thick, giảm kính), bo góc lớn/pill, viền sáng + bóng mềm, motion nhẹ, luôn có fallback surface đặc/reduced transparency và tôn trọng reduced motion. Web dùng CSS thuần + CSS Modules đặt cạnh component/page dưới `web/src/` (class camelCase, CSS custom properties từ `web/src/styles/tokens.css`) và primitive ở `web/src/components/`; mobile dùng `Theme.of(context)` + `AppTheme`/token Dart và primitive ở `mobile/lib/design/widgets/`. Nguồn token duy nhất là `design/tokens.json` (xem ADR 0007).

## Quy trình

- Feature lớn (chạm ≥ 2 app hoặc nhiều session): Spec Kit tại gốc repo —
  `/speckit.specify` → `/speckit.clarify` → `/speckit.plan` → `/speckit.tasks` → `/speckit.implement`.
  Spec nằm trong `.specify/specs/` (tạo khi chạy speckit), mô tả rõ app nào bị ảnh hưởng.
  `.specify/memory/constitution.md` hiện là template chưa điền — đừng coi là luật repo.
- Task nhỏ (1 file, sửa text, chỉnh style): làm trực tiếp, không dùng speckit.
- Không trộn `to-spec` / `to-tickets` với một feature đang chạy speckit.
- Viết code mới: `@tdd`. Bug khó: `@diagnosing-bugs`. Trước commit: `@code-review review since main`.
- Hình ảnh/kiến trúc: `/archify/architecture`, `/archify/erd`, `/archify/sequence`, `/archify/analyze`.

## Trạng thái kỹ thuật đã biết

- Server mới có `GET /health`; chưa có DB, chưa có auth, chưa có file test. Tầng dữ liệu đã chốt **MongoDB** (ADR 0003): dev dùng MongoDB local đang chạy tại `127.0.0.1:27017` (standalone, không auth, không replication), connection string qua env; thiết kế tránh transaction đa document (unique index + ghi idempotent). Mongo driver trong `go.mod` hiện vẫn chỉ là dependency **indirect**, chưa có code tầng dữ liệu.
- Web còn là trang template `create-next-app` nhưng đã **gỡ Tailwind** (ADR 0007): CSS thuần + CSS Modules + token CSS sinh từ `design/tokens.json`; đã restyle template theo **glass iOS** (ADR 0008) và có primitive `AppBackground`, `GlassSurface`, `GlassCard`, `GlassButton`, `GlassTextField`, `GlassModal`, `GlassSheet`, `GlassNavBar`, `GlassTabBar` trong `web/src/components/`. Vai trò đã chốt (ADR 0004): **landing page tĩnh** cho người dùng (không gọi API) + **web admin** cho Moderator/Super admin dùng Admin API (tag `admin`, security `adminAuth`) và client TS sinh từ contract. Chưa có test tooling (vitest/playwright) — thêm khi bắt đầu viết UI thật.
- Mobile còn là app counter template (`lib/main.dart`), có 1 smoke widget test; chưa có state management, networking, routing. Là client duy nhất cho core loop người dùng. Đã có `mobile/lib/design/tokens.dart` (sinh tự động), `mobile/lib/design/app_theme.dart` (`AppTheme.light` gắn vào `MaterialApp`) và primitive glass iOS trong `mobile/lib/design/widgets/`; màn hình counter đã restyle dùng `AppBackground` + `GlassCard`. Cấu trúc `lib/features/...` trong `mobile/AGENTS.md` là quy ước dự kiến, chưa tồn tại.
- `GLOSSARY.md` đã có ở gốc repo (do `grill-with-docs` / `domain-modeling` duy trì). `docs/next16-notes.md` chưa có — tạo trước khi code web.
- `contracts/openapi.yaml` đã ở v0.2.0 (Swipe thay Like chung, Gender/`preferredGenders`, pause/resume, account deletion, photo upload qua server/Cloudinary, unmatch/unblock/report, Admin API, mô tả WebSocket bằng `x-websocket`). Chưa có codegen client từ contract (TODO).
- Quyết định kiến trúc đã chốt thêm: MongoDB (ADR 0003), Web = landing + admin (ADR 0004), WebSocket realtime v1 (ADR 0005), Photo lưu trên Cloudinary qua server (ADR 0006), CSS thuần + CSS Modules + design tokens chung, không Tailwind (ADR 0007), ngôn ngữ giao diện glass iOS dùng chung web + mobile (ADR 0008); Admin API nằm chung `openapi.yaml`; auth nhiều Session + refresh token xoay vòng.
