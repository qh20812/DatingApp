# ADR 0005 — WebSocket cho realtime ngay từ v1

- **Trạng thái**: Accepted
- **Ngày**: 2026-12-15
- **Người quyết định**: Huỳnh Ngọc Quí

## Bối cảnh

Contract hiện tại chỉ mô tả REST cho Match/Message. Chat là trải nghiệm chính của sản phẩm; người quyết định muốn tin nhắn và tương tác trong Match đến tức thời ngay trong v1, không chờ polling.

## Quyết định

Dùng **WebSocket** ngay từ v1 cho các sự kiện realtime:

- Message mới trong Match đang hoạt động.
- Cập nhật Read receipt.
- Sự kiện có Match mới cho người đang online.
- Typing indicator trong Match đang hoạt động.
- Presence (online/offline).

Mọi thay đổi vẫn được ghi vào MongoDB trước khi đẩy sự kiện; client offline đồng bộ lại qua REST khi mở app/kết nối lại. Quyền riêng tư: chỉ hai người trong cùng Match đang hoạt động mới thấy Presence của nhau, không có last-seen timestamp; typing indicator chỉ trong Match và tự hết hạn khi ngừng soạn. Chưa làm gì thêm ngoài phạm vi trên (không gọi thoại/video, không gửi ảnh trong chat).

## Hệ quả

- Server cần WebSocket endpoint có xác thực bằng access token, quản lý kết nối theo Account/Profile, và broadcast sự kiện theo Match; contract cần bổ sung mô tả/event schema cho kênh WebSocket sau phiên grill.
- REST endpoints cho Match/Message vẫn là nguồn đồng bộ và lịch sử; WebSocket chỉ là kênh đẩy sự kiện, không thay thế REST.
- Khi chạy nhiều instance server, cần lớp pub/sub giữa các instance (để sau, chưa thuộc v1 dev).
- Mobile cần xử lý reconnect, đồng bộ lại tin nhắn/read receipt bị lỡ khi mất kết nối.
- Typing indicator và Presence là dữ liệu tạm thời, không lưu lâu dài.

## Phương án đã cân nhắc

- **REST polling cho hội thoại đang mở**: đơn giản, khớp contract hiện tại, nhưng bị loại vì người quyết định muốn realtime và có typing/presence ngay từ v1.
- **Server-Sent Events**: đẩy tin đến một chiều dễ hơn, nhưng typing/read receipt/presence cần hai chiều nên phải thêm kênh gửi ngược; bị loại.
