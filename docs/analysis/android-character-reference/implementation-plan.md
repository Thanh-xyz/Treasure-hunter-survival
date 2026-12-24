# Kế Hoạch Chỉnh Sửa Nhân Vật (Implementation Plan)

Theo quy tắc workflow của dự án (`SCOUT -> BRAINSTORM -> PLAN -> HUMAN APPROVAL -> IMPLEMENT -> TEST -> REVIEW -> PR -> MAIN`), tài liệu này mô tả các bước kỹ thuật cần thực hiện sau khi được phê duyệt.

---

## 1. Mục Tiêu Kỹ Thuật

Nâng cấp hệ thống hiển thị nhân vật `CharacterPaperdoll` để đạt độ tương đồng cao nhất với bản gốc Android:
1. Thêm bóng đổ mặt đất (`Drop Shadow`) chuẩn xác dưới bàn chân.
2. Cân chỉnh animation Chết (`Death`) ngã nghiêng tự nhiên ~ -60° như hình ảnh thực tế.
3. Cải thiện cơ chế hiển thị Tóc (`Hair`) và Mũ (`Helmet`) để hỗ trợ các mũ có khe hở cho tóc thò ra hai bên.
4. Bổ sung hỗ trợ màu da (`Skin Tint / Modulate`) cho thân và chân (cho phép nhân vật da người trắng, da orc/goblin xanh...).
5. Bảo toàn 100% khả năng tương thích ngược với hệ thống save, LAN networking và các test hiện có.

---

## 2. Các Bước Thực Hiện Chi Tiết

### Bước 1: Thêm Ground Drop Shadow vào `CharacterPaperdoll`
- **File cần chỉnh:** [`character_paperdoll.gd`](file:///home/thanh/Documents/1.Projects/emberfield/sense/entities/player/character_paperdoll.gd) và [`character_paperdoll.tscn`](file:///home/thanh/Documents/1.Projects/emberfield/sense/entities/player/character_paperdoll.tscn).
- **Thực hiện:**
  - Thêm một `Sprite2D` tên `Shadow` vào `Skeleton` tại vị trí tiếp đất `Vector2(0, 9)` với `z_index = -4`.
  - Tạo texture elip mềm bằng procedural gradient hoặc sprite đen bán trong suốt `Color(0, 0, 0, 0.45)` với kích thước ~20x6 px.
  - Giữ cố định bóng trong các animation để bóng bám chặt mặt đất mà không bị bay lơ lửng.

### Bước 2: Tinh Chỉnh Animation Chết (`Death Animation`)
- **File cần chỉnh:** [`character_paperdoll.gd`](file:///home/thanh/Documents/1.Projects/emberfield/sense/entities/player/character_paperdoll.gd).
- **Thực hiện:**
  - Trong `_build_death()`:
    - Thay đổi góc quay `Skeleton:rotation_degrees` từ `-90.0°` thành `-60.0°`.
    - Điều chỉnh offset `Skeleton:position` thành `Vector2(-3, 5)` để cơ thể nằm sát mặt đất.
    - Giữ `Shadow` mờ đi nhẹ hoặc cố định vị trí tiếp đất.

### Bước 3: Cải Thiện Cơ Chế Tóc và Mũ
- **File cần chỉnh:** [`character_paperdoll.gd`](file:///home/thanh/Documents/1.Projects/emberfield/sense/entities/player/character_paperdoll.gd).
- **Thực hiện:**
  - Thêm thuộc tính `keep_hair_with_helmet: bool = false`.
  - Khi set mũ (`set_helmet`), nếu mũ thuộc loại hở tóc (như `viking_helmet_1` hay mũ chiến binh), tóc không bị tắt hoàn toàn mà vẫn có thể hiển thị dưới lớp mũ.

### Bước 4: Hỗ Trợ Đổi Màu Da (Skin Tone / Tint)
- **File cần chỉnh:** [`character_paperdoll.gd`](file:///home/thanh/Documents/1.Projects/emberfield/sense/entities/player/character_paperdoll.gd).
- **Thực hiện:**
  - Thêm phương thức `set_skin_modulate(color: Color) -> void`.
  - Áp dụng màu cho `torso`, `head`, `arm_l`, `arm_r`, `foot_l`, `foot_r`.
  - Giữ nguyên màu của trang phục (`cloth`), tóc (`hair`), mũ (`helmet`) và vũ khí (`weapon`).

---

## 3. Quy Trình Kiểm Thử & Nghiệm Thu (Testing & Verification)

1. Chạy test suite `tests/character_paperdoll_test.gd` ở chế độ headless:
   ```bash
   godot --headless --path . tests/CharacterPaperdollTest.tscn
   ```
2. Chạy render runner để xuất ảnh kiểm tra giao diện nhân vật:
   ```bash
   godot --headless --path . tests/CharacterMenuRenderRunner.tscn
   ```
3. Chạy test tích hợp toàn diện:
   ```bash
   tools/run_tests.sh
   ```
4. Đối chiếu ảnh render đầu ra với ảnh chụp gốc từ thiết bị Android để nghiệm thu.
