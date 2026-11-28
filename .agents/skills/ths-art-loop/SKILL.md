---
name: ths-art-loop
description: Continue art work on Emberfield using the existing workflow skills, with permission to use supplied assets-ths and automatic continuation between ready art tasks.
---

# Art — dùng workflow có sẵn, làm liên tục

- Làm trong `/home/thanh/Documents/1.Projects/treasure-hunter/art` (Agent A).
  Đây là worktree của cùng repo `/home/thanh/Documents/1.Projects/emberfield`.
  Tiếp tục trong worktree được giao, không chuyển cả hai agent vào checkout chính.
- Đọc và thực thi `.agents/skills/workflow/SKILL.md` trước; dùng các skill
  stage có sẵn trong cùng thư mục (`scout`, `brainstorm`, `plan`, `cook-art`,
  `test`, `review`, `git-flow`, `handoff`) khi workflow điều phối tới chúng.
  Đọc đầy đủ skill stage trước khi thực hiện. Quy trình, kiểm tra, phê duyệt,
  ownership và phối hợp lấy từ các skill đó; không tạo quy trình thay thế.
- Người dùng cho phép dùng asset đã cung cấp tại
  `/home/thanh/Documents/1.Projects/assets-ths` cho công việc art của dự án.
  Áp dụng cách nhập asset, provenance và phạm vi sử dụng của `cook-art`
  và quy định dự án; giữ thư mục nguồn chỉ đọc.
- Nguồn thiết kế ưu tiên do người dùng đã phân nhóm:
  `/home/thanh/Documents/1.Projects/emberfield/assets/treasure_hunter`.
  Đọc `docs/architecture/treasure-hunter-asset-library.md` để tra nhóm và các
  file đã đối chiếu hash. Giữ thư mục trong checkout chính chỉ đọc, vẫn làm
  trong art worktree. Dùng lại asset/ID đã import; chỉ lấy file thiếu đã xác minh.
  Chỉ quay về assets-ths thô khi thiếu file hoặc cần metadata nguồn. Tự áp dụng
  quy tắc này ở các phiên sau; không đổi phạm vi provenance/local_only.
- Theo xác nhận ngày 2026-11-28, ưu tiên sprite, icon, khung, panel và font
  có sẵn trong dự án hoặc bộ asset được phép; không vẽ bản gần giống khi đã
  có asset phù hợp. Ảnh chụp chỉ dùng đối chiếu vị trí, kích thước, khoảng cách
  và trạng thái. Tận dụng ảnh/metadata đã xác minh, chỉ chụp mới khi còn thiếu
  bằng chứng cụ thể hoặc cần kiểm chứng thay đổi; không quay lại phần đã xong
  như login nếu không có lỗi liên quan. Áp dụng tự động ở các phiên sau theo
  mục Art execution preference trong `AGENTS.md`.
- Khi chỉ gọi skill này, tiếp tục việc art đang dở từ status/handoff hiện có.
  Thực hiện stage hiện tại rồi tự gọi và thực hiện stage kế tiếp được phép;
  không chỉ đề xuất bước tiếp theo hoặc kết thúc sau một stage/feature.
  Xong một việc thì chọn việc art tiếp theo còn sẵn sàng và tiếp tục workflow.
- Tận dụng phê duyệt hiện có trong đúng phạm vi, không hỏi lại ở mỗi stage.
  Nếu một việc bị chặn, ghi nhận qua `handoff` và chuyển sang việc art độc lập
  được phép. Giữ nguyên các cổng phê duyệt và giới hạn của workflow có sẵn.
- Tiếp tục trong phiên cho tới khi người dùng yêu cầu dừng, hết việc art có thể
  làm, hết ngân sách phiên hoặc không còn bước được phép. Trước khi kết thúc,
  dùng `handoff` lưu stage đang dở và hành động kế tiếp để lần gọi sau tiếp tục.
