# AGENTS.md — DatingApp

Monorepo gồm 3 app dùng chung một API. Luật chung về chọn tuyến công việc nằm ở
`~/.config/opencode/AGENTS.md`; file này chỉ ghi những gì riêng của dự án.

## Bố cục & lệnh

| Thư mục | Stack | Chạy / kiểm tra |
| --- | --- | --- |
| `server/` | Go 1.26.3 + Gin 1.12 | `cd server; go run .` (PORT, mặc định 8080) |
| `web/` | Next.js 16.5.1 + React 19.3 + Tailwind 4.3, pnpm 11.3.0 / Node 22 | `cd web; pnpm dev` (3000) |
| `mobile/` | Flutter 3.50.1 / Dart 3.14, Android-only | `cd mobile; flutter run` |
| `contracts/` | OpenAPI 3.1 (`openapi.yaml`) | nguồn sự thật của API |
| `docs/` | ADR, ghi chú | xem `docs/README.md` |

Kiểm tra trước commit (PowerShell — dùng `;` giữa các lệnh):

```powershell
cd server; go vet ./...; go build ./...; go test ./...
cd web; pnpm lint; pnpm build          # CI chạy pnpm install --frozen-lockfile
cd mobile; flutter analyze; flutter test
```

- Test đơn lẻ: `cd server; go test ./... -run TestName`; `cd mobile; flutter test test/widget_test.dart`.
- Web **chưa có** test runner (vitest/playwright) — thêm khi bắt đầu viết UI thật.
- CI (`.github/workflows/ci.yml`) lọc theo path; đổi `contracts/**` kích hoạt cả 3 job.
- Thư mục lệnh phải là `server/`, `web/`, `mobile/` — không có script gốc repo.

## Luật bắt buộc

1. **Contract-first**: mọi thay đổi API bắt đầu ở `contracts/openapi.yaml`. Không sửa server/client theo kiểu ngược lại; PR đổi API mà không đổi `contracts/` sẽ bị từ chối. Đổi tên field là breaking (bump version hoặc giữ field cũ một chu kỳ).
2. **Không viết tay code sinh**: client TS/Dart sẽ sinh từ contract; đừng sửa file trong thư mục generated. **Codegen chưa được thiết lập** (TODO trong `docs/README.md`) — hiện chưa có thư mục generated nào, đừng giả định có lệnh sinh client.
3. **Next.js 16 không giống bản trong training data.** Trước khi viết bất kỳ code web nào, đọc `web/node_modules/next/dist/docs/` (package có thể không thấy từ gốc repo). `web/AGENTS.md` do Next sinh và sẽ bị ghi lại — đừng xóa nó khỏi diff. Config đang bật `cacheComponents` và `partialPrefetching` trong `web/next.config.ts`; Tailwind 4 qua loader `@tailwindcss/turbopack`.
4. **Flutter dùng `package:material_ui/material_ui.dart`**, không phải `package:flutter/material.dart`. Giữ nhất quán với code hiện có; đổi thì phải có ADR. Xem thêm `mobile/AGENTS.md` (quy ước riêng của mobile).
5. **Không commit secret**: chỉ `.env.example`. Token, connection string, keystore để ngoài repo.
6. **Không commit artefact**: `node_modules/`, `.next/`, `build/`, `.dart_tool/`, `.archify/`. Đã có `.gitignore`.
7. **Test là điều kiện merge**: endpoint mới cần Go test; hành vi UI cần test Flutter hoặc web; bug fix cần regression test.
8. **Một feature = một PR**; branch protection bật trên `main`, không force push. Quyết định kiến trúc khó đảo ngược ghi ADR mới trong `docs/adr/NNNN-ten-ngan.md`, không sửa ADR cũ.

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

- Server mới có `GET /health`; chưa có DB, chưa có auth, chưa có file test. Mongo driver có trong `go.mod` nhưng chỉ là dependency **indirect** và **chưa chốt** Mongo hay Postgres — cần ADR trước khi thêm tầng dữ liệu.
- Web còn là trang `create-next-app`; chưa có test tooling (vitest/playwright) — thêm khi bắt đầu viết UI thật.
- Mobile còn là app counter template (`lib/main.dart`), có 1 smoke widget test; chưa có state management, networking, routing. Cấu trúc `lib/features/...` trong `mobile/AGENTS.md` là quy ước dự kiến, chưa tồn tại.
- `GLOSSARY.md` và `docs/next16-notes.md` được nhắc trong `docs/README.md` nhưng **chưa có** — tạo khi có nội dung thật.
- Chưa có codegen client từ `contracts/openapi.yaml` (TODO).
