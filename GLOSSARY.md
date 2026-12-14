# DatingApp

Ngữ cảnh sản phẩm hẹn hò dành cho người trưởng thành: khám phá ứng viên, quyết định Like/Pass, Match và nhắn tin 1:1, cùng các công cụ an toàn như Block và Report.

## Language

### Danh tính & hồ sơ

**Account**:
Danh tính dùng để đăng nhập của một người dùng. Mỗi Account sở hữu đúng một Profile.
_Avoid_: User, tài khoản người dùng

**Session**:
Phiên đăng nhập của một Account trên một thiết bị. Một Account có thể có nhiều Session song song; từng Session có thể bị thu hồi khi đăng xuất hoặc khi Account bị khoá.
_Avoid_: Login, token, phiên làm việc

**Profile**:
Hồ sơ hẹn hò công khai của một người trưởng thành, gồm tên hiển thị, ảnh, tiểu sử, giới tính, ngày sinh và gu hẹn hò. Mỗi Profile thuộc đúng một Account.
_Avoid_: User, hồ sơ tài khoản, nick

**Pause**:
Trạng thái chủ Profile tạm ẩn mình khỏi Discover, không nhận và không tạo Swipe mới, trong khi Match và Message hiện có vẫn hoạt động bình thường. Pause có thể kết thúc bằng Resume.
_Avoid_: Deactivate, ẩn tài khoản, offline

**Resume**:
Hành động kết thúc Pause để Profile trở lại Discover.
_Avoid_: Unpause, bật lại, kích hoạt lại

**Account deletion**:
Hành động chủ Account tự vô hiệu Account vĩnh viễn. Profile biến mất khỏi Discover, mọi Match đang có kết thúc; dữ liệu được giữ ẩn cho an toàn và vận hành, và email không thể đăng ký lại.
_Avoid_: Xoá cứng, deactivate, xoá tài khoản tạm thời

**Photo**:
Một ảnh thuộc sở hữu của một Profile. Mỗi Profile có từ 1 đến 6 Photo, Photo đầu tiên là ảnh chính và thứ tự do chủ Profile quyết định.
_Avoid_: Avatar, image

**Birth date**:
Ngày sinh của chủ Profile, không thay đổi sau khi đăng ký và chỉ chủ Profile được thấy.
_Avoid_: DOB, ngày sinh công khai

**Age**:
Tuổi của chủ Profile tại thời điểm được xem, suy ra từ Birth date; là thông tin tuổi duy nhất người khác được thấy.
_Avoid_: Tuổi lưu sẵn, tuổi cố định

**Gender**:
Giới tính tự khai của chủ Profile: woman, man hoặc nonbinary.
_Avoid_: Sex, giới tính sinh học

**Preference**:
Gu hẹn hò của một Profile gồm khoảng tuổi chấp nhận, các Gender muốn thấy và khoảng cách tối đa. Mặc định là 18–99 tuổi, 100 km và cả ba Gender, với minAge ≤ maxAge.
_Avoid_: Filter, tiêu chí lọc, showMe

**Location**:
Vị trí của chủ Profile, chỉ dùng nội bộ để tính Distance và không hiển thị cho Profile khác.
_Avoid_: Toạ độ công khai, điểm hẹn

**Distance**:
Khoảng cách giữa hai Profile được làm tròn tới 1 km, dùng để lọc và hiển thị ứng viên.
_Avoid_: Khoảng cách chính xác, toạ độ

### Khám phá & quyết định

**Candidate**:
Profile có thể xuất hiện trong Discover của một người xem: thoả Preference của cả hai bên, chưa từng bị người xem Swipe, không bị Block, không ở trạng thái Pause, Suspension hay bị xoá, và có ít nhất một Photo cùng Location hiện tại.
_Avoid_: Kết quả quẹt, user gợi ý

**Discover**:
Tập các Candidate mà một Profile được xem để đưa ra Swipe.
_Avoid_: Feed, danh sách quẹt, swipe deck

**Swipe**:
Quyết định một lần và vĩnh viễn của một Profile về một Profile khác, với kết quả là Like hoặc Pass. Mỗi cặp người swipe–mục tiêu có tối đa một Swipe và không đổi ý.
_Avoid_: Reaction, vote, Like (khi muốn nói chung cả Like lẫn Pass)

**Like**:
Swipe tích cực thể hiện mong muốn Match với Profile kia.
_Avoid_: Thích, tim, quẹt phải

**Pass**:
Swipe tiêu cực thể hiện không muốn gặp lại Profile kia trong Discover.
_Avoid_: Dislike, bỏ qua, quẹt trái

### Match & tin nhắn

**Match**:
Quan hệ một-một giữa hai Profile, được tạo khi cả hai đã Like nhau. Match kết thúc khi một bên Unmatch hoặc Block, hoặc khi một bên bị Suspension hay xoá Account; lịch sử được giữ lại nhưng không còn truy cập được.
_Avoid_: Kết đôi, cặp đôi, couple

**Unmatch**:
Hành động một bên kết thúc Match của mình với người kia; bên kia không được thông báo và không thể hoàn tác.
_Avoid_: Chia tay, rời match, hủy kết đôi

**Message**:
Nội dung văn bản bất biến do một người trong Match gửi cho người kia khi Match đang hoạt động; không sửa và không thu hồi.
_Avoid_: Chat, tin nhắn thoại

**Read receipt**:
Dấu cho biết người nhận đã đọc một Message và thời điểm đọc.
_Avoid_: Đã xem, seen, readAt

**Presence**:
Trạng thái online/offline của một Profile. Chỉ những Profile trong cùng Match đang hoạt động mới thấy Presence của nhau và không thấy thời điểm truy cập cuối.
_Avoid_: Last seen, online status công khai

**Typing indicator**:
Dấu cho biết người kia đang soạn tin trong Match đang hoạt động; biến mất khi ngừng soạn và không hiển thị ngoài Match.
_Avoid_: Đang nhập, typing status

### An toàn

**Block**:
Quan hệ an toàn hai chiều giữa hai Profile do một bên khởi tạo, ngăn mọi tương tác giữa họ (Discover, Swipe, Message) và kết thúc Match đang có. Bên bị Block không được thông báo và chỉ bên khởi tạo mới có thể gỡ Block.
_Avoid_: Ban, mute, report

**Unblock**:
Hành động của bên khởi tạo Block để gỡ quan hệ Block; không khôi phục Match cũ và không xoá lịch sử Swipe giữa hai bên.
_Avoid_: Bỏ chặn

**Report**:
Phản ánh của một Profile về một Profile khác vi phạm quy tắc cộng đồng, gửi cho Admin xử lý; mỗi cặp tối đa một Report và Report không tự động Block, không tự khoá, không thông báo cho bên bị Report. Report bắt đầu ở trạng thái open và kết thúc bằng actioned hoặc dismissed.
_Avoid_: Tố cáo, cờ, flag, ticket

### Quản trị & vận hành

**Admin**:
Người vận hành hệ thống dùng web admin, có tài khoản riêng và không có Profile hẹn hò. Mỗi Admin có một vai trò là Moderator hoặc Super admin.
_Avoid_: User, moderator, quản trị viên

**Moderator**:
Vai trò Admin có quyền xem và xử lý Report, tra cứu Account/Profile, Suspend và Unsuspend Account.
_Avoid_: Mod, kiểm duyệt viên

**Super admin**:
Vai trò Admin có toàn bộ quyền của Moderator, cộng quyền tạo, vô hiệu Admin khác và đổi vai trò Admin.
_Avoid_: Root, quản trị viên cấp cao

**Suspension**:
Trạng thái Account bị Admin khoá do vi phạm: không thể đăng nhập, mọi Session bị thu hồi, Profile biến mất khỏi Discover và không nhận Swipe, mọi Match đang có bị kết thúc. Suspension được gỡ bằng Unsuspend.
_Avoid_: Ban, Block, Pause

**Unsuspend**:
Hành động Moderator hoặc Super admin gỡ Suspension; Account đăng nhập và hoạt động bình thường trở lại nhưng Match cũ không khôi phục.
_Avoid_: Unban, mở khoá
