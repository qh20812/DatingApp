# AGENTS.md — DatingApp

Monorepo gồm 3 app dùng chung một API. Luật chung về chọn tuyến công việc nằm ở
`~/.config/opencode/AGENTS.md`; file này chỉ ghi những gì riêng của dự án.

## Bố cục

| Thư mục | Stack | Chạy |
| --- | --- | --- |
| `server/` | Go 1.26 + Gin 1.12 | `cd server; go run .` (PORT, mặc định 8080) |
| `web/` | Next.js 16.5.1 + React 19 + Tailwind 4, pnpm | `cd web; pnpm dev` |
| `mobile/` | Flutter 3.50 / Dart 3.14, Android-only | `cd mobile; flutter run` |
| `contracts/` | OpenAPI 3.1 | nguồn sự thật của API |
| `docs/` | ADR, ghi chú | — |

## Luật bắt buộc

1. **Contract-first**: mọi thay đổi API bắt đầu ở `contracts/openapi.yaml`. Không sửa server/client theo kiểu ngược lại.
2. **Không viết tay code sinh**: client TS/Dart sinh từ contract; đừng sửa file trong thư mục generated.
3. **Next.js 16 không giống bản trong training data.** Trước khi viết bất kỳ code web nào, đọc `web/node_modules/next/dist/docs/`. `web/AGENTS.md` do Next sinh ra và sẽ được tái tạo.
4. **Flutter dùng `package:material_ui/material_ui.dart`**, không phải `package:flutter/material.dart`. Giữ nhất quán với code hiện có; đổi thì phải có ADR.
5. **Không commit secret**: chỉ `.env.example`. Token, connection string, keystore để ngoài repo.
6. **Không commit artefact**: `node_modules/`, `.next/`, `build/`, `.dart_tool/`, `.archify/`. Đã có `.gitignore`.
7. **Test là điều kiện merge**: endpoint mới cần Go test; hành vi UI cần test Flutter hoặc web; bug fix cần regression test.

## Quy trình

- Feature lớn (chạm ≥ 2 app hoặc nhiều session): Spec Kit tại gốc repo —
  `/speckit.specify` → `/speckit.clarify` → `/speckit.plan` → `/speckit.tasks` → `/speckit.implement`.
  Spec nằm trong `.specify/specs/`, mô tả rõ app nào bị ảnh hưởng.
- Task nhỏ (1 file, sửa text, chỉnh style): làm trực tiếp, không dùng speckit.
- Không trộn `to-spec` / `to-tickets` với một feature đang chạy speckit.
- Viết code mới: `@tdd`. Bug khó: `@diagnosing-bugs`. Trước commit: `@code-review review since main`.
- Hình ảnh/kiến trúc: `/archify/architecture`, `/archify/erd`, `/archify/sequence`, `/archify/analyze`.

## Trạng thái kỹ thuật đã biết

- Server mới có `GET /health`; chưa có DB, chưa có auth. Mongo driver có trong `go.mod` nhưng **chưa chốt** Mongo hay Postgres — cần ADR trước khi thêm tầng dữ liệu.
- Web còn là trang `create-next-app`; chưa có test tooling (vitest/playwright) — thêm khi bắt đầu viết UI thật.
- Mobile còn là app counter template; chưa có state management, networking, routing.
- Chưa có codegen client từ `contracts/openapi.yaml` (TODO).

## Kiểm tra trước khi commit

```powershell
cd server; go vet ./...; go test ./...
cd web; pnpm lint; pnpm build
cd mobile; flutter analyze; flutter test
```
