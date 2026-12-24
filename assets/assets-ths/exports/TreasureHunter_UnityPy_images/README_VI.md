# Treasure Hunter 4.3.6 - UnityPy image export

## Ket qua

- Tong so anh PNG hop le: 23.505
- Texture2D: 5.086
- Sprite da cat tu atlas: 18.419
- Unity Data: 16.216 anh
- Addressables: 7.289 anh
- Anh PNG loi khi kiem tra: 0
- RAM trong luc chay 2 tien trinh: cao nhat khoang 18%

Co 9 doi tuong `Font Texture` khong duoc xuat vi day chi la placeholder rong:
kich thuoc 0x0, khong chua du lieu anh. Day khong phai anh bi loi hoac bi mat.

## Thu muc

- `unity_data/textures/`: texture tu `assets/bin/Data`.
- `unity_data/sprites/`: sprite gameplay da tach tu atlas.
- `addressables/textures/`: texture tu cac Addressables bundle.
- `addressables/sprites/`: sprite tu cac Addressables bundle.
- `unity_data/manifest.csv`: danh sach anh trong Unity Data.
- `addressables/manifest.csv`: danh sach anh trong Addressables.
- `summary.txt`: thong ke tong hop.
- `logs/`: log cua cac tien trinh trich xuat.

Ten thu muc con la ten Unity asset file hoac CAB bundle. Ten moi anh co dang:

`TenAsset__PathID.png`

`PathID` duoc them vao ten de tranh ghi de khi nhieu asset trung ten.

## Cong cu

- UnityPy 1.25.4
- Pillow 12.3.0
- texture2ddecoder 1.0.6
- etcpak 0.9.15

Script co the chay lai tai:

`/home/thanh/Documents/1.Projects/assets-ths/scripts/export_treasure_hunter_images.py`
