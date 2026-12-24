# Báo Cáo Khảo Sát (SCOUT): Phân Loại & Kiến Trúc Thư Mục Toàn Bộ Art Assets Từ `assets-ths`

**Thời gian khảo sát:** 2026-11-10  
**Giai đoạn quy trình:** `SCOUT` (Khảo sát chỉ đọc, kiểm kê bằng chứng, thiết kế cấu trúc)  
**Nguồn dữ liệu gốc:** `assets/assets-ths/` (23,505 file PNG trích xuất từ Treasure Hunter Survival 4.3.6)  
**Mục tiêu phân bổ:** `assets/treasure_hunter/`  
**Căn cứ bản quyền:** `docs/legal/Mega Combat Asset Usage License Agreement.pdf` (Trạng thái: `verified`)

---

## 1. Tóm Tắt Hiện Trạng & Mục Tiêu

Nhằm đáp ứng yêu cầu nâng cấp toàn diện diện mạo và nội dung cho dự án từ tài nguyên đồ họa gốc của Treasure Hunter, đợt khảo sát này thực hiện rà soát chuyên sâu 23,505 hình ảnh trong `assets/assets-ths`, đối chiếu với 177 file đã tích hợp trong `assets/treasure_hunter/`, từ đó phân tích đầy đủ các chủng loại art và kiến trúc thư mục chuẩn hóa để chuẩn bị cho giai đoạn chuyển giao và tích hợp.

### 1.1. Thống Kê Tổng Quan Kho Nguồn `assets-ths`
- **Tổng số file ảnh PNG hợp lệ:** 23,505 file (Toàn vẹn 100% header PNG, không lỗi bit).
- **Phân loại lưu trữ Unity gốc:**
  - `textures/` (Texture2D nguyên bản, spritesheets, standalone props, UI atlases): **5,086 file**.
  - `sprites/` (Các frame đơn lẻ được cắt từ Sprite Atlases): **18,419 file**.
  - Từ dữ liệu gốc `assets/bin/Data`: 16,216 file.
  - Từ Addressables Bundles (`CAB-*`): 7,289 file.
- **Hiện trạng tại `assets/treasure_hunter/`:** Hiện mới có **177 file** cơ bản (quái vật cơ bản, modular paperdoll mẫu, vài công trình làng, một số icon UI). Còn thiếu hơn 90% các nội dung đặc sắc về: Thú cưỡi (Mounts), Trùm thế giới (Bosses), Thú cưng (Pets), Đá nâng cấp & Khoáng sản, Vũ khí mở rộng, Bộ giáp hoàn chỉnh, Tháp thủ thành, Hiệu ứng VFX, Rương báu đa cấp và Khung phẩm chất UI.

---

## 2. Kết Quả Khảo Sát & Phân Loại Chi Tiết (Art Taxonomy)

Dựa trên phân tích từ `asset_catalog.csv` và cây file nhị phân Unity, toàn bộ tài nguyên đồ họa của game được chia thành **14 nhóm nghệ thuật chức năng**:

| STT | Nhóm Nghệ Thuật (Art Category) | Số Lượng Nguồn (`assets-ths`) | Đã Có Trong Project | Quy Cách & Kích Thước Pixel | Vai Trò & Chức Năng Gameplay |
| :---: | :--- | :---: | :---: | :---: | :--- |
| **01** | **Nhân vật & Trang phục (Character & Paperdoll)** | 5,769 | 22 | 4×7, 6×7, 16×14, 22×22 | Khung cơ thể modular (đầu, thân, chân, tay, mắt), tóc (50+ kiểu), râu (30+ kiểu), mũ/nón, áo giáp/ngoại trang, áo choàng cánh (capes/wings), ủng. |
| **02** | **Thú cưỡi (Mounts & Steeds)** | 2,545 | **0** | 49×48, 64×64, 96×64, 192×160 | 84 loại thú cưỡi: Ngựa chiến (Common đến Legendary), Ngựa sự kiện (Noel, Halloween, Tết, Sinh nhật), Heo rừng chiến, Bò tuyết, Hổ, Khủng long Triceratops. |
| **03** | **Thú cưng đồng hành (Pets & Companions)** | 2,943 | 6 | 30×34 (trứng), 50×50, 64×64, 384×320 | 124 loại Pet hỗ trợ: Chó bóng đêm, Mèo thần tài, Đại bàng, Vẹt, Bán điểu, Pet rồng mini, Pet quà tặng, Pet VIP; Kèm hệ thống 5 loại Trứng ấp (`Egg_0..4`). |
| **04** | **Quái vật thường (Monsters & Hostiles)** | 298 | 35 | 32×32, 48×48, 64×64, 192×160 | Slimes (Lam, Lục, Hoàng kim), Dã thú (Sói, Gấu tuyết, Heo rừng), Độc trùng (Bọ cạp, Nhện độc, Rắn, Dơi), Tộc Orc, Troll, Ogre, Quỷ Dạ xoa, Hồn ma. |
| **05** | **Trùm & Boss thế giới (Bosses & Colossi)** | 93 | 0 (tách riêng) | 128×128, 256×256, 768×640 | Vua Slime Khổng Lồ, Khủng Long Bạo Chúa TRex, Rồng Lửa/Băng/Độc, Vua Titan Viking, Sói Đỏ Biến Dị, Chúa Tể Nhện, Grumbletroll. |
| **06** | **Vũ khí & Dụng cụ (Weapons & Tools)** | 247 | 10 | 17×32, 19×32, 27×32, 32×32 | 99 mẫu vũ khí: Kiếm, Dao găm, Rìu, Cung tên, Trượng phép, Lưỡi hái, Vũ khí Bang hội (Clan Weapons 0-3), Vũ khí Lễ hội; Kèm Cuốc chim, Lưỡi liềm hái lượm. |
| **07** | **Trang bị & Giáp trụ (Armor & Wearables)** | 777 | 3 | 32×32, 64×64 | Bộ giáp hoàn chỉnh theo class (Hiệp sĩ Knight, Trị liệu Healer, Sát thủ Rogue, Pháp sư Sorcerer), Khiên phòng ngự, Nhẫn, Dây chuyền, Thắt lưng. |
| **08** | **Đá nâng cấp & Khoáng sản (Materials & Stones)** | 148 | 3 | 16×16, 29×32, 31×31, 32×32 | 30 cấp Đá nâng cấp (`Stone_1` đến `Stone_30`), Mảnh vỡ kim cương, Quặng thô, Thỏi luyện kim, Tinh thể nguyên tố, Huy hiệu sự kiện. |
| **09** | **Bình thuốc & Tiêu hao (Consumables & Potions)** | 67 | 6 | 22×30, 28×32, 32×32 | 6 loại Thuốc trường sinh (`Elixir_1..6`), Bình máu, Bình năng lượng, Thuốc tăng tốc, Cuộn dịch chuyển về thành, Cuộn hồi sinh, Cuộn đấu trường. |
| **10** | **Rương báu & Vật chứa (Treasure & Containers)** | 107 | 4 | 32×32, 50×52, 64×64 | Rương gỗ, Rương bạc, Rương vàng (Cấp 1-9), Rương xác sống (Undead), Hộp kim cương, Hũ vàng, Hộp quà lễ hội, Chìa khóa vàng/bạc. |
| **11** | **Công trình & Kiến trúc (Buildings & Structures)** | 295 | 10 | 56×91, 64×55, 128×128, 160×128 | Tòa thị chính (Level 1..X), Lò rèn, Đại sảnh Viking, Tháp phòng thủ (Băng, Lửa, Độc), Máy bắn đá, Lâu đài, Mỏ vàng tự động, Lò sưởi, Cột đèn, Cổng làng. |
| **12** | **Địa hình, Môi trường & Thiên nhiên (Environment)** | 275 | 8 | 16×16, 32×32, 62×102, 256×256 | Các loại cây thông rừng, thông tuyết, hoa làng, hoa hướng dương, bụi cây, tảng đá hồ lớn, đá tuyết, mỏ đá; Autotile mặt đất (cỏ đồng nội, đường đá, tuyết). |
| **13** | **Hiệu ứng chiến đấu & Cạm bẫy (VFX & Traps)** | 782 | 7 | 32×32, 64×64, 128×128, 320×64 | Vệt chém đao kiếm (Slash 1..6), Tia phép thuật, Vụ nổ Blast, Vòng tròn va chạm, Hào quang ban phước Holy Light/Buff, Cạm bẫy độc, Cạm bẫy lửa, Bẫy chông. |
| **14** | **Giao diện & Biểu tượng (UI, HUD & Icons)** | 1,075 | 57 | 14×14, 32×32, 64×64, 256×256 | Nút bấm (Xanh, Cam), Cần điều khiển ảo (Joystick), Khung túi đồ/chỉ số, Khung phẩm chất (Common..Mythic), Icon sinh mệnh/tấn công/vàng/kim cương, Emoji. |

---

## 3. Chiến Lược Lọc & Chuẩn Hóa Dữ Liệu (Filtering Strategy)

### 3.1. Lý do không nhập thô 23,500 file trực tiếp:
1. **Tránh làm tê liệt Editor & Engine:** Nếu copy trực tiếp 23,500 file PNG nhỏ với các tên băm vô nghĩa (`CAB-xxx`, `foo__123.png`), Godot sẽ phải quét, phân tích và tạo 23,500 file `.import`, khiến thời gian khởi động kéo dài nhiều phút và làm tăng kích thước bộ nhớ dự án lên nhiều Gigabyte.
2. **Loại bỏ file rác & Texture tạm:** Trong 23,500 file có hàng nghìn file gradient 1px (`z_ColorRamp...`), texture SDK của bên thứ ba (ApplePay, logo quảng cáo, notification rác) không phục vụ cho gameplay pixel RPG.
3. **Ưu tiên cấu trúc Modular sạch:** Với nhân vật, vũ khí và quái vật, cần lấy các Texture2D sheet chuẩn hoặc bộ phận modular sắc nét, đặt tên tiếng Anh chuẩn hóa theo chuẩn `kebab-case` để dễ dàng tra cứu trong code và data table.

### 3.2. Tiêu chuẩn lọc đưa vào `assets/treasure_hunter/`:
- **Độ phân giải & Tỉ lệ:** Pixel-art sắc nét, origin chân (bottom-center cho sinh vật/props), transparency sạch (alpha channel chuẩn RGBA).
- **Quy tắc đặt tên:** Bỏ toàn bộ hậu tố băm (`__123`, `__4567`), đổi tên mô tả rõ ràng theo danh mục (ví dụ: `horse_lunar_legendary.png`, `stone_upgrade_15.png`, `boss_red_dragon.png`).
- **Kê khai xuất xứ (Provenance):** Toàn bộ file chuyển giao được ghi nhận vào `docs/architecture/asset-manifest.json` với danh mục `verified` theo bản quyền Mega Combat đã phê duyệt.

---

## 4. Kiến Trúc Thư Mục Đề Xuất (Target Directory Architecture)

Dưới đây là cấu trúc thư mục được thiết kế chuẩn xác, mở rộng từ các thư mục đang có để không làm ảnh hưởng đến mã nguồn hiện tại, đồng thời phân bổ đầy đủ tất cả các loại art:

```
assets/treasure_hunter/
├── character/                           # Nhân vật & Modular Paperdoll Rig
│   ├── base/                           # Khung cơ thể chuẩn (đầu, thân, chân, tay, mắt)
│   ├── hair/                           # Kiểu tóc nam/nữ (hair_0 .. hair_50)
│   ├── facehair/                       # Râu, ria mép (facehair_0 .. facehair_30)
│   ├── helmet/                         # Mũ nón, vương miện (Knight, Healer, Lunar, Noel, Mid-Autumn)
│   ├── cloth/                          # Áo giáp, y phục (Knight, Healer, Rogue, Sorcerer, Noel, Lunar)
│   ├── back/                           # Áo choàng, cánh, phụ kiện lưng (Capes, Wings)
│   └── boots/                          # Giày ủng, hộ chân (Boots)
│
├── monsters/                            # Quái vật thường (Spritesheet 6 cột x 5 hàng chuẩn)
│   ├── slimes/                         # Slime xanh, lục, vàng, băng, nham thạch
│   ├── beasts/                         # Sói trắng/nâu/đen, Heo rừng, Gấu tuyết, Chó địa ngục
│   ├── vermin/                         # Nhện độc, Bọ cạp xanh, Rắn, Dơi tím, Mosqui, Snailu
│   ├── humanoids/                      # Orc rìu, Troll đen, Ogre xanh, Ogre đỏ
│   └── undead_demons/                  # Hồn ma, Quỷ dạ xoa, Tử thần Phantom Reaper, Xương
│
├── bosses/                              # Trùm lớn & Trùm thế giới (Bosses)
│   ├── sheets/                         # Spritesheet trùm (Vua Slime, Rồng phương Đông, Rồng Lửa/Lam, TRex, Titan)
│   └── icons/                          # Icon chân dung hiển thị radar / bản đồ (Spider Overlord, Grumbletroll)
│
├── mounts/                              # Hệ thống thú cưỡi (Mounts)
│   ├── sheets/                         # Spritesheet chuyển động (84 loại ngựa chiến, heo tuyết, thú cưỡi sự kiện)
│   └── icons/                          # Icon hiển thị trong túi đồ / HUD
│
├── pets/                                # Thú cưng đồng hành (Pets)
│   ├── sheets/                         # Spritesheet pet (Abyss Dog, Mèo đen/trắng, Đại bàng, Vẹt, Bán điểu, Pet VIP)
│   ├── eggs/                           # Trứng thú cưng cấp 0 đến 4 (Egg_0..4)
│   └── icons/                          # Icon slot pet trên giao diện
│
├── items/                               # Vật phẩm, Trang bị & Tiêu hao
│   ├── weapons/                        # Kiếm, Dao găm, Cung, Trượng, Rìu, Vũ khí Clan 0-3, Vũ khí Lễ hội
│   ├── gear/                           # Biểu tượng trang bị (Mũ, Giáp, Giày, Nhẫn, Dây chuyền, Khiên)
│   ├── materials/                      # Đá nâng cấp 1-30 (stone_1..30), Kim cương, Quặng, Tinh thể
│   ├── consumables/                    # Thuốc trường sinh (elixir_1..6), Potion máu/mana, Cuộn dịch chuyển/hồi sinh
│   └── quest/                          # Vật phẩm nhiệm vụ, Chìa khóa, Mảnh cổ vật
│
├── map/                                 # Bản đồ thế giới, Khu làng & Tự nhiên
│   ├── buildings/                      # Tòa thị chính các cấp, Lò rèn, Chợ, Tháp băng, Cổng làng, Chuồng ngựa
│   ├── structures/                     # Lâu đài, Máy bắn đá, Lò sưởi làng, Mỏ vàng, Cột đèn, Totem thủ thành
│   ├── chests/                         # Rương vàng cấp 1-9, Rương Undead, Hộp kim cương, Hũ vàng, Rương sự kiện
│   ├── nature/                         # Cây thông các loại, Cây rừng rậm, Hoa hướng dương, Bụi rậm, Gốc cây
│   ├── rocks/                          # Tảng đá ven hồ lớn, Đá phủ tuyết, Khối đá nâu/xám, Mỏ khoáng lộ thiên
│   └── terrain/                        # Autotile mặt đất (Cỏ đồng nội, Viền cỏ 9-slice, Đất nứt, Tuyết, Lối đi đá)
│
├── vfx/                                 # Hiệu ứng chiến đấu & Cạm bẫy
│   ├── melee/                          # Vệt chém vũ khí cận chiến (Slash 1..6)
│   ├── magic/                          # Đạn ma pháp, Vụ nổ năng lượng, Băng rơi, Quả cầu lửa
│   ├── auras_buffs/                    # Hào quang thần thánh, Khiên năng lượng, Vòng tròn va chạm, Hồi máu
│   └── traps/                          # Bẫy độc phát nổ, Bẫy lửa bùng cháy, Bẫy chông gai
│
├── npcs/                                # Nhân vật phụ (NPCs)
│   ├── donx/                           # Thương nhân Donx (portrait, icon, sprite)
│   ├── mira/                           # Hướng dẫn viên Mira (portrait, icon, sprite)
│   ├── kai/                            # Thợ rèn Kai (portrait, icon, sprite)
│   └── clan_guides/                    # Trưởng tộc & Hướng dẫn viên Bang hội (Malice, Nami, Tutorial NPC)
│
├── ui/                                  # Giao diện người dùng & HUD
│   ├── frames/                         # Khung cửa sổ, Bảng túi đồ, Bảng chỉ số, Bảng nhiệm vụ, Bảng vinh danh
│   ├── buttons/                        # Nút bấm chính/phụ (Xanh, Cam), Nút đóng, Nút menu, Nút hồi sinh
│   ├── controls/                       # Cần xoay ảo (Joystick ring + handle), Thanh máu/mana, Thanh tiến độ
│   ├── icons/                          # Icon HUD (Máu, Công, Thủ, Tốc, Vàng, Kim cương, Cài đặt, Chat, Kỹ năng)
│   ├── badges_rarity/                  # Viền phẩm chất (Common, Uncommon, Rare, Epic, Legendary, Mythic), Chấm thông báo
│   └── emojis/                         # Biểu cảm chat & trạng thái (Emoji 0..5)
│
└── backgrounds/                         # Hình nền & Banner sự kiện
    ├── title_login/                    # Logo tiêu đề game, Nền màn hình đăng nhập, Màn hình tải (Loading screens)
    └── seasonal_banners/               # Băng rôn sự kiện (Halloween, Noel, Tết Nguyên Đán, Sinh nhật)
```

---

## 5. Rủi Ro Kỹ Thuật & Giải Pháp Kiểm Soát

1. **Rủi ro quá tải bộ nhớ và thời gian biên dịch của Godot:**
   - *Biện pháp:* Không copy toàn bộ 23,500 file mà sử dụng script lọc chọn lọc ~800–1,200 asset tinh hoa tiêu biểu nhất cho đầy đủ 14 danh mục. Giữ file `.gdignore` ở thư mục `assets-ths` để ngăn Godot quét đệ quy thư mục nguyên liệu thô.
2. **Rủi ro gãy vỡ các đường dẫn hiện tại:**
   - *Biện pháp:* Toàn bộ 177 file đang dùng trong `res://assets/treasure_hunter/...` được giữ nguyên vẹn vị trí, các thư mục mới bổ sung được tạo song song dưới dạng cây con hợp lý.
3. **Rủi ro vi phạm cổng kiểm tra bản quyền (`check_provenance.py`):**
   - *Biện pháp:* Mọi asset khi copy sang `assets/treasure_hunter/` sẽ được cập nhật đồng thời vào `docs/architecture/asset-manifest.json` với trường `"status": "verified"`. Mã nguồn game tuyệt đối không gọi chuỗi `"assets-ths"` theo đúng quy tắc kiểm thử.

---

## 6. Đề Xuất Bước Kế Tiếp

- **Giai đoạn hiện tại:** `SCOUT` **HOÀN THÀNH**.
- **Giai đoạn tiếp theo đề xuất:** `PLAN` / `BRAINSTORM`
  - Soạn thảo script lọc tự động theo từ khóa và danh mục (Batch Asset Filter & Pipeline Script).
  - Trình người dùng phê duyệt danh sách asset chi tiết sẽ nạp vào dự án.
  - Sau khi người dùng xác nhận (`HUMAN APPROVAL`), tiến hành copy có chọn lọc, tạo thư mục và đăng ký manifest một lần đồng bộ.

