# Phan tich Treasure Hunter Survival 4.3.6

## Ket qua

- Tep nguon: `com.megacombat.treasurehunter_4.3.6.xapk`
- Package: `com.megacombat.treasurehunter`
- Version: `4.3.6` (`versionCode 1387`)
- Engine: Unity `6000.6.2f1`, IL2CPP, kien truc ARM64
- APK chinh: `com.megacombat.treasurehunter.apk`
- Split APK: `config.arm64_v8a.apk`
- Anh truc tiep do apktool lay ra: 332 tep (331 PNG, 1 JPEG mang duoi `.png`)
- Drawable/mipmap XML: 97 tep
- Unity Addressables bundle: 4.687 tep `.bundle`

## Thu muc

- `decoded/base/`: APK chinh da giai ma bang apktool.
- `decoded/config.arm64_v8a/`: split APK ARM64 da giai ma bang apktool.
- `extracted_images/raster_from_apktool/`: anh raster co the mo truc tiep.
- `extracted_images/vector_drawables/`: drawable va mipmap XML cua Android.
- `extracted_images/image_inventory.csv`: danh sach anh, kich thuoc, dung luong va SHA-256.
- `extracted_images/contact_sheet.jpg`: anh xem nhanh cac raster da trich xuat.
- `unity_bundle_file_list.txt`: danh sach toan bo Unity bundle.

## Luu y ve asset Unity

Apktool chi giai ma tai nguyen Android. Hinh anh trong gameplay duoc Unity dong goi ben trong
`assets/bin/Data/` va `assets/aa/Android/*.bundle`, vi vay chung khong ton tai san duoi dang
PNG/JPG de apktool xuat truc tiep. Cac container goc da duoc giu nguyen trong `decoded/base/assets/`.

De xuat texture/sprite ben trong cac container nay can dung them AssetRipper, AssetStudio hoac
UnityPy co ho tro Unity 6000.6.2f1. Tai thoi diem phan tich, may khong co cac cong cu nay va ket noi
mang dong lenh khong kha dung, nen chua the chuyen 4.687 bundle thanh anh PNG.
