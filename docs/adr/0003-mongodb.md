# ADR 0003 — MongoDB làm tầng dữ liệu

- **Trạng thái**: Accepted
- **Ngày**: 2026-12-15
- **Người quyết định**: Huỳnh Ngọc Quí

## Bối cảnh

Domain đã chốt nhiều ràng buộc quan hệ: mỗi cặp Profile có tối đa một Swipe vĩnh viễn, mỗi cặp tối đa một Match 1:1 (kết thúc bởi Unmatch/Block/Suspension/Account deletion), Block và Report unique theo cặp, Discover lọc Preference hai chiều theo tuổi/giới tính/khoảng cách, Match chứa Message bất biến kèm Read receipt. Repo chưa chốt Mongo hay Postgres; `go.mod` mới có Mongo driver ở dạng indirect. Máy dev đã cài sẵn MongoDB 8.2 chạy như service Windows tại `127.0.0.1:27017`, cấu hình mặc định không có replication và không có auth.

## Quyết định

Dùng **MongoDB** làm nơi lưu trữ chính. Connection string cấu hình qua biến môi trường, dev trỏ vào MongoDB local đã có sẵn (không cần Docker Compose hay Atlas ở bước này); production để sau.

Vì MongoDB local là standalone nên không dùng multi-document transaction. Thiết kế nghiệp vụ tránh phụ thuộc transaction: dùng unique index (ví dụ cặp Swipe theo thứ tự chuẩn hoá, cặp Block, cặp Report, Match của cặp Profile) và ghi idempotent; gom dữ liệu liên quan chặt thành một document khi hợp lý. Truy vấn khoảng cách dùng geo index trên Location; dữ liệu không gian/tuổi/giới tính phục vụ Discover được lọc phía server.

## Hệ quả

- Thêm Mongo Go driver thành dependency trực tiếp; cần cơ chế khởi tạo index tường minh khi server start.
- Mọi thao tác tạo Match, cập nhật trạng thái Swipe/Block/Report phải chịu được retry và crash giữa chừng mà không cần transaction.
- Không cần sửa cấu hình MongoDB service đang chạy trên máy dev.
- Nếu sau này cần transaction thật, có thể chuyển sang replica set (dev) hoặc Mongo managed (production) mà không đổi domain.

## Phương án đã cân nhắc

- **PostgreSQL**: có transaction và PostGIS mạnh, nhưng bị loại vì người quyết định chọn MongoDB và máy dev đã sẵn MongoDB local.
- **Bật single-node replica set cho MongoDB local**: có transaction đa document nhưng phải sửa `mongod.cfg` và restart service; bị loại vì thiết kế unique + idempotent là đủ.
- **MongoDB Atlas ngay từ dev**: cần tài khoản cloud và connection string riêng; bị loại vì đã có MongoDB local.
