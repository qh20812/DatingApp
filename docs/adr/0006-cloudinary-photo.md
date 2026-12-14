# ADR 0006 — Cloudinary lưu trữ Photo qua server

- **Trạng thái**: Accepted
- **Ngày**: 2026-12-15
- **Người quyết định**: Huỳnh Ngọc Quí

## Bối cảnh

Mỗi Profile có từ 1 đến 6 Photo, Photo đầu tiên là ảnh chính; Profile cần ít nhất một Photo để xuất hiện trong Discover. Contract hiện chỉ có mảng URL ảnh, chưa có endpoint upload hay quy định ảnh được lưu ở đâu. Người quyết định chọn Cloudinary; API credentials sẽ được cung cấp sau.

## Quyết định

Client gửi file ảnh qua API upload của server (sẽ bổ sung vào contract sau phiên grill); server proxy upload lên **Cloudinary** và trả URL để lưu vào Profile. API secret của Cloudinary chỉ nằm ở server, cấu hình qua biến môi trường (chỉ `.env.example` được commit, chưa cần credentials ngay). Khi chủ Profile gỡ Photo khỏi Profile hoặc xoá Account (xoá mềm), server xoá asset tương ứng trên Cloudinary để URL cũ hết truy cập được.

## Hệ quả

- Cần thêm endpoint upload Photo (và thao tác gỡ Photo) vào `contracts/openapi.yaml` trước khi làm server/mobile.
- Server cần lưu thêm định danh asset Cloudinary (public id) bên cạnh URL để gọi xoá; không lộ secret/credentials ra client.
- Test server cần interface/giả lập Cloudinary để không gọi dịch vụ thật trong unit test.
- Photo là dữ liệu gắn với Account; khi Account deletion, asset bị xoá dù dữ liệu Account được giữ ẩn trong MongoDB.

## Phương án đã cân nhắc

- **Client tự đưa URL ảnh bên ngoài vào Profile** (như contract hiện tại): không kiểm soát được nội dung, URL có thể chết hoặc trỏ nội dung ngoài ý muốn; bị loại.
- **Object storage tương thích S3/MinIO**: linh hoạt, không lock-in nhà cung cấp, nhưng bị loại vì người quyết định chọn Cloudinary và sẽ cung cấp API.
- **Lưu binary ảnh trong MongoDB**: đơn giản hạ tầng nhưng phình DB, tải ảnh qua server chậm; bị loại.
- **Client upload trực tiếp lên Cloudinary bằng chữ ký server**: giảm băng thông server nhưng luồng phức tạp hơn và vẫn cần server xoá asset; bị loại để ưu tiên proxy upload đơn giản.
