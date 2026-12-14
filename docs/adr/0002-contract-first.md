# ADR 0002 — Contract-first với OpenAPI

- **Trạng thái**: Accepted
- **Ngày**: 2026-12-15
- **Người quyết định**: Huỳnh Ngọc Quí

## Bối cảnh

Web và mobile là hai client độc lập của cùng một API Go. Viết tay kiểu dữ liệu ở ba nơi dẫn tới lệch schema, lỗi runtime khó phát hiện, và review PR không thấy được thay đổi contract.

## Quyết định

`contracts/openapi.yaml` là nguồn sự thật duy nhất của API (OpenAPI 3.1).

1. Thay đổi API bắt đầu bằng việc sửa file này.
2. Server triển khai theo contract; client TS và Dart được **sinh** từ contract, không viết tay.
3. PR nào đổi API mà không đổi `contracts/` sẽ bị từ chối khi review.

## Hệ quả

- Cần thêm bước codegen vào pipeline (chưa thiết lập, xem TODO trong `docs/README.md`).
- Contract lệch với code là lỗi CI, không phải lỗi phát hiện muộn ở client.
- Đổi tên field là thay đổi breaking: phải bump version hoặc giữ field cũ trong một chu kỳ.

## Phương án đã cân nhắc

- **Code-first (sinh OpenAPI từ Go)**: ít bước ban đầu, nhưng client vẫn phải chờ server xong và không review được contract trước khi code. Bị loại.
