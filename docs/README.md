# Tài liệu dự án

| Đường dẫn | Nội dung |
| --- | --- |
| `contracts/openapi.yaml` | Nguồn sự thật của API mà web và mobile cùng dùng |
| `docs/adr/` | Architecture Decision Records (một quyết định một file) |
| `GLOSSARY.md` (gốc repo) | Thuật ngữ domain, do skill `grill-with-docs` / `domain-modeling` duy trì |
| `docs/next16-notes.md` | Khác biệt API của Next.js 16 so với kiến thức cũ (sẽ tạo trước khi code web) |
| `.specify/specs/` | Spec, plan, tasks của từng feature |

## Quy ước

- **Contract-first**: sửa `contracts/openapi.yaml` trước, rồi mới sửa server/client. Client sinh từ contract, không viết tay.
- **ADR**: mỗi quyết định kiến trúc khó đảo ngược có một file `docs/adr/NNNN-ten-ngan.md`, đánh số tăng dần, không sửa ADR cũ (tạo ADR mới thay thế).
- **Spec**: feature lớn đi qua Spec Kit (`.specify/`), viết tại gốc repo vì một feature thường chạm cả 3 app.
- **Hình ảnh**: artefact của Archify nằm trong `.archify/` (đã gitignore), không commit.

## Lệnh thường dùng

```powershell
# server
cd server; go vet ./...; go test ./...; go run .

# web
cd web; pnpm install; pnpm dev; pnpm lint; pnpm build

# mobile
cd mobile; flutter pub get; flutter analyze; flutter test; flutter run
```

## Định dạng ADR

Xem `docs/adr/0001-monorepo.md` làm mẫu.
