# Treasure Hunter Survival 4.3.6 - Code and mechanics analysis

Bo phan tich tinh nay bao phu:

- Android wrapper, smali, permissions, components va Pairip/Play Integrity.
- Unity scene, GameObject, MonoScript va 50.985 MonoBehaviour.
- 828 class game trong `Assembly-CSharp`.
- `libil2cpp.so`, `global-metadata.dat`, ELF symbols va identifier.
- 27 TextAsset, trong do co 24 cau hinh JSON gameplay/service.
- Network/RPC identifiers va RemoteConfig; khong ket noi den server.

Bat dau tai:

- `reports/PHAN_TICH_VI.md`: bao cao tong hop bang tieng Viet.
- `reports/ANALYSIS.md`: tong quan ky thuat.
- `reports/mechanics_summary.json`: thong ke co che chi tiet.
- `android/ANDROID_ANALYSIS.md`: lop Android va co che bao ve.
- `tables/assembly_csharp_scripts.csv`: danh muc class game.
- `tables/unity_data_script_usage.csv`: tan suat va GameObject su dung script.
- `tables/unity_data_scene_gameobjects.csv`: hierarchy scene va component.
- `configs/`: cau hinh gameplay da trich xuat.
- `native/`: metadata strings, RPC identifiers va bao cao ELF.
- `textassets/`: TextAsset nguyen ban.

Script tai tao phan tich:

- `../scripts/analyze_treasure_hunter.py`
- `../scripts/summarize_game_mechanics.py`
- `../scripts/analyze_android_layer.py`

Gioi han: day khong phai source C# goc. Logic client da duoc IL2CPP bien dich thanh ARM64;
logic server authoritative khong nam day du trong XAPK.
