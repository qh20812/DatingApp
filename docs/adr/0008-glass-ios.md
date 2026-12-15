# ADR 0008 — Ngôn ngữ giao diện glass iOS dùng chung web và mobile

- **Trạng thái**: Accepted
- **Ngày**: 2026-12-15
- **Người quyết định**: Huỳnh Ngọc Quí

## Bối cảnh

Hệ design tokens hiện tại (ADR 0007) mới có palette trung tính, spacing, typography, radius và shadow cơ bản. Sản phẩm cần một phong cách thị giác rõ ràng: **glass iOS** — hiệu ứng kính mờ hiện đại, bo góc tròn, nền có sắc pastel — áp dụng thống nhất cho landing page, web admin và mobile Android, đồng thời vẫn phải giữ khả năng đọc chữ, hiệu năng và fallback trên thiết bị yếu.

## Quyết định

1. **Phạm vi**: landing page và mobile dùng glass đầy đủ; web admin dùng cùng palette/radius/glass token nhưng dùng cấp `thick` và surface đủ tương phản cho bảng/form, fallback surface đặc khi cần, không phủ kính toàn màn hình.
2. **Ngôn ngữ thị giác**: nền pastel gradient mềm phía sau bề mặt kính; kính dùng `backdrop-filter: blur + saturate`, nền trắng bán trong, viền sáng mảnh, highlight bên trong, bóng mềm nhiều lớp; bo góc lớn (radius 16–28 px, pill cho button/input/tab bar); glass dùng cho card, modal, navbar, bottom sheet; chữ và form luôn nằm trên bề mặt đủ tương phản.
3. **Ba cấp kính** trong `design/tokens.json` (`glass.thin`, `glass.regular`, `glass.thick`): mỗi cấp có `blur`, `saturate`, `fill`, `border`, `highlight`, `shadow`. Admin dùng `thick`; `thin` cho chip/pill/toolbar; `regular` cho card/modal/nav/sheet.
4. **Theme**: light glass trước (nền pastel hồng/tím/xanh nhạt, accent primary rose hiện tại); semantic tokens tách lớp để thêm dark glass sau.
5. **Primitive dùng chung**:
   - Web (`web/src/components/`): `AppBackground`, `GlassSurface`, `GlassCard`, `GlassButton` (primary/secondary/ghost, pill), `GlassTextField`, `GlassModal`, `GlassSheet`, `GlassNavBar`, `GlassTabBar` — CSS Modules + CSS custom properties sinh từ token.
   - Mobile (`mobile/lib/design/widgets/`): `AppBackground`, `GlassContainer`, `GlassCard`, `GlassButton`, `GlassTextField`, `GlassNavBar`, `GlassTabBar`, `showGlassModal`, `showGlassSheet` — dùng `BackdropFilter`/`ClipRRect`/`BoxDecoration` với token Dart.
6. **Typography**: giữ Geist/Geist Mono cho web và Roboto hệ thống cho mobile; tinh chỉnh type scale, line-height và letter-spacing (token `font.tracking`) theo tinh thần iOS.
7. **Fallback & hiệu năng**: khi thiếu `backdrop-filter` hoặc user bật `prefers-reduced-transparency`/high contrast thì thay bằng surface đặc; giới hạn số lớp blur chồng (tối đa ~2–3), tránh blur trong list cuộn dài; mobile dùng `GlassContainer(solid: true)` hoặc fallback auto khi high contrast.
8. **Motion**: thêm token `motion.duration` + `motion.easing` (standard/spring) và micro-interaction nhẹ (hover/press scale, modal/sheet transition); tôn trọng `prefers-reduced-motion`/`MediaQuery.disableAnimations`; không làm parallax/rung phức tạp.
9. **Nền**: `AppBackground` dùng 3 mảng radial gradient pastel tĩnh (không animate), có biến thể `subtle` cho admin.
10. **Token vẫn là nguồn duy nhất**: sửa `design/tokens.json` rồi chạy `node design/build-tokens.mjs`; không sửa tay `tokens.css`/`tokens.dart`.

## Hệ quả

- Web landing template và màn hình counter mobile được restyle theo glass iOS để làm mẫu; các feature màn hình sau dùng lại primitive thay vì tự viết lại hiệu ứng kính.
- Web admin cần tuân thủ dùng variant `thick`/surface đặc cho khu vực bảng/form để giữ độ đọc.
- Thêm màu/spacing/glass token mới phải qua generator; nếu token đổi mà quên chạy script thì web/mobile lệch nhau.
- Dark glass sau này chỉ cần bổ sung semantic/glass token theo theme và cập nhật primitive.
- Hiệu ứng blur có thể tốn GPU trên máy yếu; rule giới hạn lớp blur + tránh blur trong list dài cần được review khi build màn hình thật.

## Phương án đã cân nhắc

- **Glass toàn diện kể cả thân trang/table**: ấn tượng mạnh nhưng giảm tương phản, khó đọc dữ liệu admin và nặng hiệu năng; bị loại.
- **Chỉ một cấp kính regular + solid**: ít token hơn nhưng không phân biệt được control nhỏ với card và panel admin cần đọc rõ; bị loại.
- **Background có blob chuyển động**: sinh động hơn nhưng tốn pin/FPS và cần xử lý reduced motion; bị loại để ưu tiên hiệu năng.
- **Dùng package glass có sẵn**: thêm dependency styling ngoài, trái quy ước ADR 0007; bị loại.
- **Đổi font sang system-ui/Inter**: trái quyết định font trước đó, thêm asset/dependency; bị loại.
