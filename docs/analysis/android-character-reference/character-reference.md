# Phân Tích Thiết Kế Ngoại Hình Nhân Vật (Character Reference)

Dữ liệu khảo sát được trích xuất trực tiếp từ thiết bị thật qua ADB (`Samsung Galaxy A04s - SM_A047F`, Android 14, độ phân giải 720x1600) đang chạy Treasure Hunter Survival (`com.megacombat.treasurehunter`).

---

## 1. Tỷ lệ hình thể (Body Proportions)

### A. Tỷ lệ Chibi / Super Deformed (SD 2.5 Heads)
- **Tổng chiều cao nhân vật (đứng trên mặt đất):**
  - Kích thước hiển thị màn hình: ~70 pixel màn hình (screen pixels).
  - Kích thước chuẩn Pixel-Art gốc: **35 pixel nghệ thuật (game pixels)**.
- **Phân bổ chiều cao từng bộ phận:**
  - **Đầu & Tóc/Mũ (Head + Hair/Helmet):** ~22 game pixels (~63% tổng chiều cao).
  - **Thân (Torso):** ~8.5 - 9 game pixels (~25% tổng chiều cao).
  - **Chân & Bàn chân (Legs & Feet):** ~4 game pixels (~12% tổng chiều cao).
  - **Bóng chân đất (Drop Shadow):** Hình elip dẹp, cao ~4 game pixels, rộng ~20 game pixels, nằm ngay dưới đáy bàn chân (tọa độ y chân tiếp đất).
- **Nhận xét cốt lõi:**
  - Tỷ lệ đầu chiếm hơn 60% toàn bộ chiều cao nhân vật, tạo phong cách Chibi đáng yêu đặc trưng của game.
  - Thân và chân ngắn, bàn chân nhỏ hình giọt nước/chữ nhật vát góc, không có khớp gối chi tiết.
  - Tay dạng cut-out hạt đậu/hình trụ ngắn, gắn đối xứng hai bên vai.

---

## 2. Đường viền và Phong cách Pixel Art

- **Quy chuẩn viền (Outline):**
  - Viền đen tuyệt đối 1 pixel (`#000000`) bao quanh toàn bộ các bộ phận (đầu, thân, tóc, vũ khí, chân).
  - Độ dày viền tương đương 2 screen pixels trên màn hình 720p (tỷ lệ scale nguyên bản x2 pixel-perfect).
- **Màu sắc và Đổ bóng (Shading):**
  - Phong cách Cell-Shading phẳng 2 - 3 cấp độ sáng (Base color, Highlight nhẹ ở trên đỉnh/mũi, Shadow màu tối ở đáy cằm, cổ, nách và chân).
  - Không có hiệu ứng gradient mềm (dithering rất ít hoặc không có), giữ cho sprite luôn sắc nét ở mọi độ zoom.
  - Má hồng dạng vệt ngang 2-3 pixel màu cam/vàng đất hoặc đỏ nhạt.

---

## 3. Cấu trúc Bộ Phận Cơ Thể & Modular Cut-Out

Qua phân tích giao diện "THÔNG TIN NHÂN VẬT" và cấu hình `ths_skins.json`, nhân vật được phân chia thành **4 thành phần ngoại trang gốc (Cosmetic Skin)** và **5 vị trí trang bị chiến đấu (Equipment Gear)**:

```mermaid
graph TD
    Root["Character Rig (Gốc Pivot: Chân tiếp đất)"]
    Shadow["Drop Shadow (Z: -3)"]
    Wings["Back / Wings (Z: -2)"]
    FootL["Bàn chân trái (Foot L, Z: -1)"]
    FootR["Bàn chân phải (Foot R, Z: -1)"]
    Torso["Thân người (Torso / Body Skin, Z: 0)"]
    Cloth["Trang phục / Giáp (Armor / Cloth, Z: 1)"]
    Head["Đầu / Khuôn mặt (Head Base, Z: 2)"]
    Eyes["Mắt / Biểu cảm (Eyes Skin, Z: 3)"]
    Hair["Tóc (Hair Skin / Cosmetic, Z: 4)"]
    Helmet["Mũ giáp (Helmet Gear, Z: 5)"]
    ArmL["Cánh tay trái (Arm L, Z: 1)"]
    ArmR["Cánh tay phải (Arm R, Z: 6)"]
    Weapon["Vũ khí (Weapon Gear, Z: 7)"]

    Root --> Shadow
    Root --> Wings
    Root --> FootL
    Root --> FootR
    Root --> Torso
    Torso --> Cloth
    Torso --> ArmL
    Torso --> Head
    Head --> Eyes
    Head --> Hair
    Head --> Helmet
    Torso --> ArmR
    ArmR --> Weapon
```

### Chi tiết các lớp hiển thị:
1. **Drop Shadow:** Elip màu đen mờ (`rgba(0, 0, 0, 0.45)`), z-index thấp nhất, neo cố định tại vị trí tiếp đất (Ground Origin).
2. **Back / Cánh:** Nằm sau lưng thân, hướng xòe ra hai bên vai.
3. **Chân (Feet):** 2 chân riêng biệt (`FootL`, `FootR`). Trong trạng thái đứng yên (Idle), hai chân đặt song song cách nhau ~6 pixel.
4. **Thân (Torso):** Kích thước 12x10 pixel art. Đi kèm giáp phục (`cloth`) bọc bên ngoài.
5. **Đầu (Head):** Kích thước 16x14 pixel art. Có mắt (`eye`), tóc (`hair`) và mũ (`helmet`). Mũ có thể bật chế độ "Ẩn" để lộ kiểu tóc bên dưới.
6. **Vũ khí (Weapon):** Gắn vào tay thuận (mặc định tay phải `ArmR`). Góc cầm nghiêng ~35-45 độ hướng lên trên khi đứng yên.

---

## 4. Tương tác với Thú Cưỡi (Mount) và Thú Cưng (Pet)

### A. Thú cưỡi (Mount - Fox / Horse)
- Khi cưỡi thú (Mounting):
  - Nhân vật nâng cao vị trí y (offset ~8 - 10 pixel lên lưng thú).
  - Thân dưới và chân được giấu hoặc điều chỉnh tư thế ngồi nghiêng (Rider seat).
  - Thú cưỡi chịu trách nhiệm chuyển động bước đi, người cưỡi nhấp nhô (bobbing) theo nhịp chạy của thú.
- Khi xuống thú (Dismounting):
  - Nhân vật trở về vị trí gốc trên mặt đất, chân trái và chân phải xuất hiện lại.

### B. Thú cưng (Pet)
- Thú cưng chạy theo nhân vật ở khoảng cách cố định (khoảng 35 - 50 pixel).
- Khi nhân vật đứng yên:
  - Pet dạng bay (Dơi bóng đêm / Tiên nữ): lơ lửng ngay bên trên hoặc bên cạnh đầu nhân vật.
  - Pet dạng chạy bộ (Lợn rừng / Chó sói): đứng sát cạnh chân nhân vật ở góc 45 độ phía sau hoặc ngang hàng.
