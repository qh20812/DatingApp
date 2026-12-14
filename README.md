# DatingApp

Monorepo cho DatingApp: API Go, web Next.js và app Flutter dùng chung một contract.

## Thành phần

| Thư mục | Stack | Lệnh |
| --- | --- | --- |
| `server/` | Go 1.26 + Gin | `cd server; go run .` → http://localhost:8080/health |
| `web/` | Next.js 16.5 + React 19 + Tailwind 4 | `cd web; pnpm dev` → http://localhost:3000 |
| `mobile/` | Flutter 3.50 (Android) | `cd mobile; flutter run` |
| `contracts/` | OpenAPI 3.1 | nguồn sự thật của API |
| `docs/` | ADR + tài liệu | xem `docs/README.md` |

## Nguyên tắc

1. **Contract-first**: sửa `contracts/openapi.yaml` trước khi sửa server hoặc client.
2. **Một feature = một PR**: branch protection bật trên `main`, không force push.
3. **CI theo path**: chỉ job bị ảnh hưởng chạy (`server/**`, `web/**`, `mobile/**`, `contracts/**`).
4. **Quy ước agent**: xem `AGENTS.md` (gốc), `web/AGENTS.md` (Next 16), `mobile/AGENTS.md` (Flutter).

## Bắt đầu

```powershell
git clone https://github.com/qh20812/DatingApp.git
cd DatingApp

cd server; go run .                 # API
cd web; pnpm install; pnpm dev      # web
cd mobile; flutter pub get; flutter run
```

## Kiểm tra

```powershell
cd server; go vet ./...; go test ./...
cd web; pnpm lint; pnpm build
cd mobile; flutter analyze; flutter test
```

## Quyết định kiến trúc

- [ADR 0001 — Monorepo](docs/adr/0001-monorepo.md)
- [ADR 0002 — Contract-first với OpenAPI](docs/adr/0002-contract-first.md)
