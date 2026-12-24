# Bảng Đối Chiếu Game Gốc (THS) và Project Hiện Tại (Emberfield)

Dữ liệu so sánh được lập dựa trên hình ảnh chụp trực tiếp từ runtime Android của Treasure Hunter Survival và mã nguồn của Godot 4.6 project.

---

## 1. Bảng So Sánh Chi Tiết

| Tiêu chí | Game gốc (Treasure Hunter) | Project hiện tại (Emberfield) | Đánh giá sai lệch | Giải pháp điều chỉnh |
|---|---|---|---|---|
| **Engine & Kiến trúc hiển thị** | Unity 6000 IL2CPP, Anima2D / 2D Animation cut-out | Godot 4.6, CharacterPaperdoll (Cut-out rig với AnimationPlayer) | Tương đồng về mặt kiến trúc cut-out phân mảnh | Giữ nguyên kiến trúc `CharacterPaperdoll` trong Godot |
| **Tổng chiều cao nhân vật** | ~35 pixel art (hiển thị ~99 screen px trên màn hình 720x1600) | Base ~35 pixel art, `paperdoll.scale = (1.5, 1.5)`, Camera zoom (2, 2) → 105 screen px | Sai lệch rất nhỏ (~6%), tỷ lệ hiển thị chuẩn xác | Tinh chỉnh vị trí gốc Y tiếp đất để cân đối hoàn hảo |
| **Tỷ lệ đầu : thân : chân** | Đầu ~22 px (63%), Thân ~8.5 px (25%), Chân ~4 px (12%) | Đầu 22-25 px, Thân 10 px, Chân 7 px | Khớp với tỷ lệ Chibi 2.5 đầu | Duy trì tỷ lệ sprite cut-out hiện tại |
| **Bóng chân đất (Drop Shadow)** | Elip đen mờ `rgba(0, 0, 0, 0.45)`, kích thước 20x6 px, cố định dưới chân | Đang dùng sprite `Aura` quay vòng màu vàng (`Color(1.0, 0.85, 0.3, 0.75)`) | **Thiếu bóng đổ tối mặt đất thực tế** | Thêm node `DropShadow` cố định z-index thấp nhất dưới chân |
| **Ngoại hình & Màu da** | Hỗ trợ da người trắng, da xanh Orc/Goblin (`Body Skin`), tóc cam, mắt biểu cảm | Đang mặc định texture da trắng `body_white.png` | Cần hỗ trợ đa dạng màu da / skin color modulate | Thêm hỗ trợ skin color / texture vào `CharacterPaperdoll` |
| **Hiển thị Tóc & Mũ** | Mũ đội đè lên đầu nhưng lọn tóc hai bên (`Hair Loops`) vẫn hiện ra ngoài | Hiện tại khi có mũ thì `hair.visible = false` hoàn toàn | **Mất tóc khi đội mũ có khe hở** | Cho phép tóc hiển thị chọn lọc hoặc chia tóc trước/sau |
| **Animation Đi bộ (Walk)** | Chân luân phiên xoay nhấc bước, đầu nhấp nhô nhẹ 1 px, thân lắc lư 3-5° | Đã có `_build_walk_down`, `_build_walk_side` nội suy Cubic | Chuyển động cơ bản đã có, cần kiểm tra timing | Tinh chỉnh track nhún trục Y của đầu và bàn chân |
| **Animation Chết (Death)** | Nhân vật ngã gục 45-60°, mắt chuyển nhắm `_ _`, nằm dài trên đất | Skeleton quay -90°, vị trí dịch (-5, 6) | Góc quay -90° hơi cứng so với dáng nằm chéo 45-60° thực tế | Điều chỉnh góc quay ngã `rotation_degrees` mềm mại hơn |
| **Hiển thị Thú cưỡi (Mount)** | Người cưỡi nhấc bổng 8-10 px, chân giấu/ngồi yên ngựa, thú cưỡi chuyển động | Đã có logic `RIDER_HIP_Y` và shader rider seat | Đã được thiết kế theo đúng yêu cầu chủ dự án | Giữ nguyên và bảo đảm đồng bộ khi bật/tắt mount |
| **Vị trí Thú cưng (Pet)** | Pet bay lơ lửng sát đầu, pet chạy bộ đứng góc 45° sau chân | `PetFollower` theo sau người chơi | Tương đồng | Duy trì khoảng cách bám theo (follow distance ~35-45 px) |

---

## 2. Kết Luận Khảo Sát

1. **Điểm mạnh của project hiện tại:**
   - Hệ thống `CharacterPaperdoll` đã sử dụng đúng các asset cut-out gốc trích xuất từ Treasure Hunter (`assets/treasure_hunter/character/`).
   - Tỷ lệ khung xương và kích thước hiển thị trên màn hình gần như hoàn hảo so với bản gốc trên Android (~99 px vs 105 px).
   - Tốc độ và cơ chế nội suy 60 FPS qua `AnimationPlayer` hoàn toàn tương thích với lối hiển thị của game gốc.

2. **Các điểm cần hoàn thiện:**
   - **Bổ sung Drop Shadow chuẩn:** Tạo sprite bóng đổ hình elip màu đen bán trong suốt đặt dưới chân nhân vật (ngay trên mặt đất, dưới chân và thân).
   - **Giữ lọn tóc hai bên khi đội mũ thích hợp:** Một số mũ như Viking Helmet có khe hai bên cho phép tóc thò ra, không nên ẩn hoàn toàn hair khi helmet có khe hở hoặc cung cấp chế độ hiển thị phù hợp.
   - **Dáng ngã khi Chết (Death Pose):** Cân chỉnh lại góc quay ngã của skeleton về góc ~ -60° thay vì -90° vuông góc để nhân vật nằm nghiêng tự nhiên như bản gốc.
