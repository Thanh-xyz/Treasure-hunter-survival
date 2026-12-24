# Phân Tích Chuyển Động Nhân Vật (Animation Analysis)

Khảo sát dựa trên video runtime trích xuất từ thiết bị Android (`move.mp4`, `ths-attack-proof.mp4`, `combat-attack-20261103.mp4`) và các frame phân tích chuyển động trong `walk_cycle/`.

---

## 1. Cơ Chế Chuyển Động (Animation Mechanism)

Treasure Hunter Survival sử dụng cơ chế **Cut-Out 2D Skeletal Animation (khung xương 2D dạng Anima2D/Spine trong Unity)** kết hợp sprite pixel art:
- Không phải dạng đổi sprite sheet tĩnh khung hình rời rạc (như game 8-bit/16-bit truyền thống).
- Các bộ phận cơ thể (Đầu, Thân, Tay, Chân, Vũ khí, Cánh) là các Sprite2D độc lập được gắn vào hệ thống xương (Bone Hierarchy).
- Chuyển động được nội suy mượt mà (Interpolated Smooth Animation) ở tốc độ khung hình 30 - 60 FPS.

---

## 2. Chi Tiết Các Trạng Thái Animation

| Trạng thái | Thời lượng chu kỳ | Số keyframe chính | Hành vi chuyển động của các bộ phận |
|---|---|---|---|
| **Idle (Đứng yên)** | 1.0s – 1.2s | 3 keyframes | • Toàn bộ cơ thể thở nhấp nhô nhẹ theo trục Y (biên độ 1 – 2 px).<br>• Cánh tay cầm vũ khí khẽ nâng hạ nhẹ.<br>• Bóng dưới chân (`Drop Shadow`) giữ nguyên cố định không dịch chuyển. |
| **Walk (Đi bộ / Chạy)** | 0.45s – 0.5s | 4 keyframes | • Hai bàn chân (`FootL` & `FootR`) luân phiên xoay tiến và lùi, nâng lên khỏi mặt đất khi bước tới.<br>• Thân người khẽ nghiêng góc 3° – 5° theo nhịp bước.<br>• Đầu nhún xuống 1 px khi chân tiếp đất và nảy lên khi nhấc chân.<br>• Cánh tay cầm vũ khí đung đưa đối nghịch với bước chân. |
| **Attack (Tấn công)** | 0.25s – 0.35s | 3 keyframes | • Khởi đầu: Tay cầm vũ khí giương cao ra phía sau (góc ~60°).<br>• Chém: Vung mạnh vũ khí xuống phía trước theo hình vòng cung (góc ~ -30°).<br>• Đồng thời kích hoạt hiệu ứng vệt chém (Slash VFX) và rung nhẹ thân người.<br>• Kết thúc: Vũ khí hồi về tư thế chuẩn bị (Ready/Idle). |
| **Hurt (Bị thương)** | 0.2s | 2 keyframes | • Nhân vật nháy trắng/đỏ (Modulate color flash).<br>• Khẽ lùi nhẹ (Recoil twitch) 1 – 2 px.<br>• Thời gian bất tử (I-frame) ~0.5 giây. |
| **Death (Chết)** | 0.8s | 3 keyframes | • Nhân vật ngã nghiêng về một bên (xoay góc ~45° – 60°).<br>• Thân và đầu chạm đất nằm dài.<br>• Mắt chuyển sang trạng thái nhắm nghiền (dạng vệt ngang `_ _`).<br>• Vũ khí và cánh tay hạ sát đất, bóng chân đất thu nhỏ hoặc giữ cố định. |

---

## 3. Quy Tắc 4 Hướng Nhìn (Directional Facing)

Game xử lý 4 hướng di chuyển chính:

1. **Down (Hướng Nam / Nhìn thẳng):**
   - Khuôn mặt nhìn trực diện người chơi.
   - Thân áo và giáp hiển thị toàn bộ mặt trước.
   - Tay phải cầm vũ khí ở góc 45° bên phải.
   - Chân hai bên cách đều trục giữa.

2. **Up (Hướng Bắc / Nhìn sau lưng):**
   - Nhân vật quay lưng lại màn hình.
   - Mặt và mắt bị che khuất.
   - Tóc sau lưng và cánh (`Wings/Cape`) đè lên thân người.
   - Vũ khí giơ cao hoặc ép sát lưng.

3. **Side (Left & Right - Hướng Tây & Đông):**
   - Sử dụng chung một bộ keyframe chuyển động nhìn nghiêng.
   - Khi nhìn sang Phải (`Right`): Scale trục X giữ nguyên dương (`scale.x = 1.0`).
   - Khi nhìn sang Trái (`Left`): Lật đối xứng toàn bộ rig (`scale.x = -1.0`).
   - Thứ tự hiển thị Z-index của tay và vũ khí được điều chỉnh để vũ khí không bị thân người che khuất bất hợp lý.
