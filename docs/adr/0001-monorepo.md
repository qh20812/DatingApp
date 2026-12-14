# ADR 0001 — Một monorepo cho server, web và mobile

- **Trạng thái**: Accepted
- **Ngày**: 2026-12-15
- **Người quyết định**: Huỳnh Ngọc Quí

## Bối cảnh

DatingApp gồm ba thành phần dùng chung một API: `server/` (Go + Gin), `web/` (Next.js), `mobile/` (Flutter Android). API là hợp đồng chung; thay đổi một endpoint thường kéo theo thay đổi client ở cả hai phía. Quy mô hiện tại: một sản phẩm, một nhóm nhỏ.

## Quyết định

Dùng **một repository** `DatingApp` chứa cả ba thư mục, với `contracts/openapi.yaml` làm nguồn sự thật. CI dùng path filter để chỉ chạy phần bị ảnh hưởng.

## Hệ quả

- Thay đổi xuyên stack nằm trong một PR, review và revert cùng lúc.
- Chỉ một `.specify/`, một issue tracker, một `GLOSSARY.md`.
- Cần kỷ luật: `.gitignore` gộp, CI path filter, tránh commit artefact (`node_modules/`, `.next/`, `build/`, `.dart_tool/`).
- Release vẫn tách được bằng tag (`server-v*`, `mobile-v*`) và workflow riêng.
- Nếu sau này cần tách (team riêng, quyền truy cập riêng) thì dùng `git subtree split -P mobile -b mobile-only` để giữ history.

## Phương án đã cân nhắc

- **3 repo riêng**: cần 3 PR đồng bộ cho mỗi thay đổi contract, dễ lệch version, phải nhân bản spec/tài liệu. Bị loại vì chi phí phối hợp lớn hơn lợi ích ở quy mô hiện tại.
