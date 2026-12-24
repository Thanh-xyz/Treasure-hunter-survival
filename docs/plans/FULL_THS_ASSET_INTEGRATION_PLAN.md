# Kế Hoạch Triển Khai (PLAN): Tích Hợp Toàn Diện Kho Art Tinh Hoa `assets-ths` Vào `assets/treasure_hunter`

**Ngày lập kế hoạch:** 2026-11-10  
**Giai đoạn:** `PLAN` (Lập kế hoạch chi tiết, không sửa mã nguồn dự án)  
**Nhánh Git:** `feature/treasure-hunter-full-assets`  
**Căn cứ phê duyệt:** Người dùng đã xác nhận quy mô tích hợp kho tài nguyên tinh hoa  
**Căn cứ pháp lý:** `docs/legal/Mega Combat Asset Usage License Agreement.pdf` (Trạng thái: `verified`)

---

## 1. Mục Tiêu & Phạm Vi (Scope)

### 1.1. Phạm vi thực hiện:
Tích hợp chọn lọc khoảng **800 đến 1,200 art assets tinh hoa** từ `assets/assets-ths` vào `assets/treasure_hunter/`, bao phủ toàn diện 14 nhóm chức năng nghệ thuật:
1. **Character & Paperdoll (`character/`):**
   - Tóc (`hair/`): 50 kiểu tóc nam & nữ.
   - Râu (`facehair/`): 30 kiểu râu & ria mép.
   - Mũ nón (`helmet/`): Knight, Healer, Lunar, Noel, Mid-Autumn, Viking, Vương miện.
   - Áo giáp/Y phục (`cloth/`): Knight, Healer, Rogue, Sorcerer, Noel, Lunar, Halloween.
   - Phụ kiện lưng (`back/`): Áo choàng (Capes), Cánh thiên thần/ác quỷ (Wings), Ba lô sự kiện.
   - Giày ủng (`boots/`): Các loại ủng giáp và giày chiến.
2. **Mounts (`mounts/`):**
   - 84 loại thú cưỡi đầy đủ phẩm chất (Common, Rare, Epic, Legendary, Mythic).
   - Ngựa chiến, Ngựa sự kiện (Noel, Halloween, Tết, Sinh nhật), Heo rừng tuyết, Bò tuyết, Triceratops.
   - Spritesheet chuyển động (`sheets/`) và biểu tượng túi đồ (`icons/`).
3. **Pets (`pets/`):**
   - 124 loại thú cưng đồng hành: Chó bóng đêm Abyss Dog, Mèo đen/trắng, Đại bàng, Vẹt, Bán điểu, Rồng con, Pet VIP, Pet Lễ hội (`sheets/`).
   - Hệ thống 5 cấp Trứng thú cưng (`eggs/`): `egg_0` đến `egg_4`.
   - Icon slot pet trên giao diện (`icons/`).
4. **Monsters (`monsters/`):**
   - Các biến thể Slime (xanh, lục, vàng, băng, magma).
   - Dã thú (Sói các màu, Heo rừng, Gấu tuyết, Chó địa ngục).
   - Độc trùng (Bọ cạp xanh, Nhện độc, Rắn, Dơi tím, Mosqui, Snailu).
   - Tộc Orc, Troll, Ogre, Quỷ Dạ xoa, Hồn ma.
5. **Bosses (`bosses/`):**
   - Spritesheet trùm lớn (`sheets/`): Vua Slime Khổng Lồ, Khủng Long Bạo Chúa TRex, Rồng Băng/Lửa/Độc, Vua Titan Viking, Sói Đỏ Biến Dị.
   - Icon chân dung radar/bản đồ (`icons/`): Spider Overlord, Grumbletroll, World Bosses.
6. **Weapons & Tools (`items/weapons/`):**
   - 89 mẫu vũ khí còn thiếu: Kiếm, Dao găm, Rìu, Cung, Trượng phép, Lưỡi hái, Vũ khí Bang hội (Clan 0-3), Vũ khí Lễ hội.
   - Dụng cụ hái lượm: Cuốc chim khai khoáng, Lưỡi liềm gặt hái.
7. **Gear & Equipment (`items/gear/`):**
   - Biểu tượng trang bị: Giáp trụ 4 hệ (Knight, Healer, Rogue, Sorcerer), Khiên, Nhẫn, Dây chuyền, Thắt lưng.
8. **Materials & Stones (`items/materials/`):**
   - Đầy đủ 30 cấp Đá nâng cấp (`stone_1` đến `stone_30`).
   - Kim cương, Quặng sắt/vàng/bạc, Thỏi đúc, Tinh thể nguyên tố, Mảnh vỡ cổ vật.
9. **Consumables (`items/consumables/`):**
   - Thuốc trường sinh (`elixir_1` đến `elixir_6`).
   - Bình máu (HP), Bình năng lượng (MP), Thuốc tăng tốc độ chạy.
   - Cuộn dịch chuyển về làng (Town Portal Scroll), Cuộn hồi sinh (Revive Scroll), Cuộn đấu trường.
10. **Treasure & Containers (`map/chests/`):**
    - Rương vàng cấp 1-9 (`chest_gold_tier1..9`), Rương xác sống (Undead), Hộp kim cương, Hũ vàng, Hộp quà lễ hội.
    - Chìa khóa vàng, Chìa khóa bạc, Chìa khóa hầm ngục.
11. **Buildings & Fortifications (`map/buildings/`):**
    - Tòa thị chính các cấp (Town Hall Lvl 1..X), Lò rèn (Forge), Chợ/Cửa hàng (Market/Store), Tháp băng (Frost Tower), Tháp lửa (Fire Tower), Tháp độc (Poison Tower), Chuồng ngựa, Cổng làng.
12. **Structures (`map/structures/`):**
    - Lâu đài ngoài thế giới (Castle), Máy bắn đá (Catapult), Lò sưởi làng (Fireplace), Mỏ vàng tự động (Gold Miner), Cột đèn đường, Cột Totem bảo vệ.
13. **Environment & Terrain (`map/nature/`, `map/rocks/`, `map/terrain/`):**
    - Cây cối: Cây thông rừng, Thông tuyết, Cây cổ thụ, Hoa làng, Hoa hướng dương, Bụi rậm, Gốc cây.
    - Tảng đá: Tảng đá hồ lớn, Khối đá phủ tuyết, Mỏ quặng lộ thiên, Boulders.
    - Autotile mặt đất: Cỏ đồng nội, Viền cỏ 9-slice, Đất nứt nẻ, Tuyết trắng, Đường đá làng.
14. **VFX & Traps (`vfx/`):**
    - Vệt chém cận chiến: Slash 1..6.
    - Ma pháp & Đạn đạo: Đạn phép, Vụ nổ Blast, Mưa băng tuyết, Quả cầu lửa.
    - Hào quang: Holy Light, Holy Buff, Khiên chắn năng lượng, Vòng tròn chấn động Impact Circle.
    - Cạm bẫy: Cạm bẫy độc phát nổ, Bẫy lửa phun trào, Cạm bẫy chông sắt.
15. **NPCs (`npcs/`):**
    - Donx (Thương nhân), Mira (Hướng dẫn), Kai (Thợ rèn), Malice & Nami (Trưởng bang), Trưởng lão làng, NPC tân thủ.
16. **UI & HUD (`ui/`):**
    - Khung viền phẩm chất: Common, Uncommon, Rare, Epic, Legendary, Mythic.
    - Bảng cửa sổ: Khung túi đồ, Bảng chỉ số, Bảng nhiệm vụ, Bảng vinh danh.
    - Nút bấm & Điều khiển: Nút Xanh/Cam, Nút đóng, Nút menu, Nút hồi sinh; Joystick ảo (Vành xoay + Cần gạt).
    - Icon hệ thống & Biểu cảm: Icon Máu, Công, Thủ, Tốc, Vàng, Kim cương, Cài đặt, Bản đồ; Emoji 0..5.
17. **Backgrounds (`backgrounds/`):**
    - Logo tiêu đề game, Nền đăng nhập máy chủ, Màn hình chờ (Loading screen), Băng rôn lễ hội (Halloween, Noel, Tết).

### 1.2. Loại trừ rõ ràng (Exclusions):
- Tuyệt đối **không copy** toàn bộ 23,500 file thô dạng mã băm vô nghĩa (`CAB-xxx`, `foo__123.png`).
- Loại bỏ các file rác SDK quảng cáo bên thứ ba (ApplePay, biểu tượng in-app purchase, notification drawables).
- Loại bỏ các file gradient 1px (`z_ColorRamp...`).
- Không sửa đổi thư mục gốc `assets/assets-ths` (duy trì trạng thái read-only tuyệt đối).
- Không phá vỡ hay xóa bỏ bất kỳ file nào trong số 177 file hiện có của `assets/treasure_hunter/`.

---

## 2. Kế Hoạch Tệp Tin (File Inventory & Ownership)

| Tệp Tin | Hành Động | Trách Nhiệm | Mục Đích |
| :--- | :--- | :--- | :--- |
| `tools/assets/extract_ths_assets.py` | Tạo mới | Tooling | Script Python quét có chọn lọc từ `assets-ths`, chuẩn hóa tên gọi sang `kebab-case`, sao chép vào đúng 14 thư mục và sinh metadata manifest. |
| `assets/treasure_hunter/**` | Bổ sung | Art / Assets | Chứa ~800–1,200 asset đồ họa tinh hoa chuẩn hóa. |
| `docs/architecture/asset-manifest.json` | Cập nhật | Architecture | Đăng ký toàn bộ asset mới với trạng thái `"verified"` theo giấy phép Mega Combat. |
| `docs/plans/FULL_THS_ASSET_INTEGRATION_PLAN.md` | Tạo mới | Plan Documentation | Lưu trữ kế hoạch chi tiết đã được phê duyệt trong repository. |

---

## 3. Thứ Tự Triển Khai (Execution Order)

```mermaid
flowchart TD
    P1["Bước 1: Viết script lọc tools/assets/extract_ths_assets.py"] --> P2["Bước 2: Chạy kiểm thử thử nghiệm (--dry-run)"]
    P2 --> P3["Bước 3: Thực thi trích xuất & đăng ký asset-manifest.json"]
    P3 --> P4["Bước 4: Godot Headless Editor Import (.import sinh tự động)"]
    P4 --> P5["Bước 5: Chạy toàn bộ Test Suites & Provenance Gate"]
    P5 --> P6["Bước 6: Commit lên branch feature/treasure-hunter-full-assets"]
```

### Chi tiết từng bước:

#### Bước 1: Xây dựng bộ lọc trích xuất thông minh `tools/assets/extract_ths_assets.py`
- Lập bản đồ quy tắc trích xuất cho 14 danh mục nghệ thuật dựa trên `asset_catalog.csv` và cây thư mục `exports/TreasureHunter_UnityPy_images/`.
- Tự động bỏ các hậu tố băm (`__123`, `__4567`), chuyển đổi tên thành `kebab-case` thân thiện (ví dụ: `Horse_LunarNewYear_2_Epic__1.png` $\rightarrow$ `mounts/sheets/horse_lunar_new_year_epic.png`).
- Tự động kiểm tra file trùng lặp (deduplication) để giữ lại phiên bản có chất lượng texture cao nhất.

#### Bước 2: Chạy thử nghiệm (--dry-run)
- Kiểm tra danh sách chính xác các file sẽ được tạo ra.
- Xác nhận số lượng nằm trong khoảng mục tiêu (~800–1,200 file) và không xung đột với 177 file đang dùng.

#### Bước 3: Thực thi trích xuất & Cập nhật Manifest
- Chạy script copy thực tế vào `assets/treasure_hunter/`.
- Tự động bổ sung các bản ghi tương ứng vào `docs/architecture/asset-manifest.json` với trường:
  - `"source": "assets/assets-ths/..."`
  - `"license": "Mega Combat Asset Usage License Agreement"`
  - `"status": "verified"`

#### Bước 4: Khởi chạy Godot Import
- Chạy `godot --headless --editor --quit` để engine tự động quét và sinh file `.import` cho toàn bộ asset mới (chỉ mất ~5-10 giây vì đã có `.gdignore` chặn thư mục gốc).

#### Bước 5: Kiểm tra toàn vẹn & Chạy Test Suite
- Chạy kiểm tra bản quyền:
  ```bash
  python3 -I tools/provenance/check_provenance.py --mode dev
  python3 -I tools/provenance/test_check_provenance.py
  ```
- Chạy toàn bộ 18 bộ test headless của dự án:
  ```bash
  tools/run_tests.sh
  ```
  Yêu cầu bắt buộc: **100% test pass (ALL PASSED, failures = 0)**.

#### Bước 6: Đóng gói Git Commit
- `git add assets/treasure_hunter/ docs/architecture/asset-manifest.json tools/assets/extract_ths_assets.py`
- Commit với thông điệp rõ ràng theo chuẩn Conventional Commits.

---

## 4. Kiểm Soát Rủi Ro & Cơ Chế Khôi Phục (Rollback)

1. **Rủi ro xung đột đường dẫn:**
   - 177 file hiện có tuyệt đối không bị di chuyển hay đổi tên.
2. **Rủi ro lỗi cú pháp hoặc fail test:**
   - Cổng kiểm thử `tools/run_tests.sh` đảm bảo phát hiện ngay bất kỳ lỗi biên dịch nào trước khi đánh dấu hoàn thành.
3. **Cơ chế khôi phục tức thì:**
   - Nếu có bất kỳ sự cố nào xảy ra trong quá trình copy, lệnh `git restore assets/treasure_hunter docs/architecture/asset-manifest.json` sẽ đưa repository về trạng thái sạch ban đầu trong 1 giây.

