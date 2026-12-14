# ADR 0004 — Web là landing page và khu làm việc của Admin

- **Trạng thái**: Accepted
- **Ngày**: 2026-12-15
- **Người quyết định**: Huỳnh Ngọc Quí
- **Thay thế một phần**: ADR 0001, ADR 0002 (phần mô tả web là client người dùng dùng chung API)

## Bối cảnh

ADR 0001, ADR 0002, `README.md`, `AGENTS.md` và mô tả trong `contracts/openapi.yaml` đều mô tả `web/` là client Next.js dùng chung API với mobile, có sinh client TS từ contract. Thực tế sản phẩm chỉ có một client người dùng là **mobile Android**; người dùng thường không có chức năng gì trên web. Web đảm nhiệm hai việc khác nhau: trang quảng cáo + link tải app cho người dùng, và khu làm việc cho **Admin** (Moderator, Super admin) để xử lý Report, tra cứu Account/Profile, Suspend/Unsuspend.

## Quyết định

1. **Web cho người dùng** chỉ là landing page tĩnh giới thiệu sản phẩm và link tải app; không gọi API của app, không có đăng nhập/đăng ký/hồ sơ/discover/chat.
2. **Web admin** là nơi làm việc của Admin: đăng nhập riêng bằng tài khoản Admin, dùng Admin API trong cùng `contracts/openapi.yaml` với tag `admin` và security scheme `adminAuth`, tách khỏi auth của người dùng. Client TS cho web admin được sinh từ contract; landing page không cần codegen.
3. **Mobile Android** là client duy nhất cho toàn bộ core loop của người dùng.
4. Hai vai trò Admin: **Moderator** (Report, tra cứu, Suspend/Unsuspend) và **Super admin** (toàn bộ quyền Moderator + quản lý Admin khác); admin đầu tiên seed qua env/CLI, không có đăng ký công khai.

## Hệ quả

- Phần mô tả web là client người dùng trong ADR 0001/0002, `README.md`, `AGENTS.md`, `docs/README.md` bị thay thế bởi ADR này; các file đó cần được cập nhật sau phiên grill (không sửa ADR cũ).
- Contract cần bổ sung nhóm endpoint Admin và security scheme `adminAuth`; codegen TS chỉ phục vụ web admin.
- Web không cần test hành vi người dùng app; vẫn cần test cho UI admin khi bắt đầu làm admin console.
- Quyền riêng tư và luật lệ của người dùng app không áp dụng cho landing page (trang công khai).

## Phương án đã cân nhắc

- **Web là client đầy đủ cho người dùng**: trái với thực tế sản phẩm chỉ dùng mobile, nhân đôi công sức và contract cho hai client; bị loại.
- **Tách `contracts/admin-openapi.yaml` riêng**: giữ được ranh giới API nhưng phá vỡ quy ước một nguồn sự thật duy nhất; bị loại.
- **Không đưa Admin API vào contract, viết tay client web**: trái nguyên tắc contract-first và không sinh được client; bị loại.
