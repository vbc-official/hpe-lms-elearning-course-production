# Quy trình sản xuất khóa học E-Learning và vận hành hệ thống LMS

> **Nhóm chuyên môn:** Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục | **Kho độc lập:** `vbc-official/hpe-lms-elearning-course-production` | **Giấy phép:** MIT

Thiết lập quy trình sản xuất bài giảng số E-Learning từ kịch bản phân cảnh (Storyboard), quay dựng Micro-learning, đóng gói chuẩn SCORM/xAPI đến cấu hình và vận hành hệ thống quản lý học tập (LMS) ổn định.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quy trình sản xuất khóa học E-Learning và vận hành hệ thống LMS** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Tổ chức giáo dục, doanh nghiệp hoặc chuyên gia cần số hóa chương trình đào tạo trực tiếp thành khóa học E-Learning chuyên nghiệp.
- Đội ngũ vận hành LMS cần chuẩn hóa cấu trúc khóa học, quyền truy cập, bài kiểm tra tự động và theo dõi tiến độ học viên.
- Cần xử lý vấn đề video bài giảng quá dài, học viên nhanh chán hoặc lỗi không ghi nhận tiến độ học trên LMS.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `hpe-lms-elearning-course-production` để thực hiện: Quy trình sản xuất khóa học E-Learning và vận hành hệ thống LMS."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quy trình sản xuất khóa học E-Learning và vận hành hệ thống LMS."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quy trình sản xuất khóa học E-Learning và vận hành hệ thống LMS."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Chuẩn đóng gói học liệu số quốc tế SCORM 1.2 / SCORM 2004 và xAPI (Experience API / Tin Can API) về ghi nhận trạng thái hoàn thành.
- Mô hình thiết kế giảng dạy ADDIE (Analysis - Design - Development - Implementation - Evaluation) và nguyên tắc Mayer's Multimedia Learning.
- Thông tư 09/2021/TT-BGDĐT (và quy định về tổ chức đào tạo trực tuyến, bảo vệ bản quyền học liệu số).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Đề cương khóa học (Syllabus)** | Danh sách học phần, bài học, mục tiêu đầu ra và tài liệu chuyên môn gốc từ giảng viên (SME). |
| **Nền tảng LMS sử dụng** | Tên hệ thống (Moodle, Canvas, Teachable, Hệ thống nội bộ) và chuẩn tương thích (MP4, SCORM, H5P, xAPI). |
| **Nguồn lực sản xuất Media** | Thiết bị quay phim/âm thanh, phần mềm dựng/tương tác (Articulate Storyline, Camtasia, Canva) và nhân sự biên tập. |
| **Chính sách bảo mật học liệu** | Yêu cầu chống tải lậu video (DRM, Watermark động), giới hạn thiết bị đăng nhập và thời hạn truy cập khóa học. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Đề cương khóa học (Syllabus)": "<Danh sách học phần, bài học, mục tiêu đầu ra và >",
  "Nền tảng LMS sử dụng": "<Tên hệ thống (Moodle, Canvas, Teachable, Hệ thốn>",
  "Nguồn lực sản xuất Media": "<Thiết bị quay phim/âm thanh, phần mềm dựng/tương>",
  "Chính sách bảo mật học liệu": "<Yêu cầu chống tải lậu video (DRM, Watermark động>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Chia nhỏ cấu trúc bài học theo chuẩn Micro-learning
  - Cắt nhỏ mỗi bài giảng thành các video đơn vị 5-10 phút (mỗi video giải quyết đúng 1 khái niệm hoặc 1 thao tác kỹ năng).
  - Xen kẽ giữa các video là hoạt động tương tác nhanh: câu hỏi trắc nghiệm 2-3 câu, bài tập kéo thả H5P hoặc tình huống thực hành.

### Bước 2: Viết kịch bản phân cảnh (Storyboard) và chuẩn bị Slide
  - Soạn Storyboard chi tiết gồm 3 cột: Thời lượng - Lời thoại (Audio Script) - Hình ảnh/Chữ hiển thị (Visual/On-screen text).
  - Thiết kế Slide tinh giản theo nguyên tắc Mayer: tối đa 30-40 chữ/slide, ưu tiên sơ đồ trực quan, cỡ chữ lớn dễ đọc trên màn hình điện thoại.

### Bước 3: Quay dựng, xử lý âm thanh và đóng gói chuẩn SCORM/LMS
  - Kiểm soát chất lượng âm thanh sạch (không tạp âm, âm lượng chuẩn -14 LUFS), hình ảnh 1080p và gắn phụ đề tiếng Việt cho người học.
  - Xuất bản gói học liệu (MP4 + PDF/Worksheet hoặc gói SCORM 1.2/xAPI) và kiểm tra dung lượng tải mượt trên mạng di động 4G.

### Bước 4: Cấu hình khóa học, điều kiện hoàn thành và phân quyền trên LMS
  - Thiết lập thứ tự mở khóa tuần tự (Prerequisites), điều kiện hoàn thành từng bài (xem >= 80-90% thời lượng video và đạt >= 70-80% điểm quiz).
  - Cấu hình cấp Chứng nhận hoàn thành (Certificate) tự động, bật Watermark mã học viên và kiểm thử toàn bộ luồng học bằng tài khoản học viên thử nghiệm (QA Test).

### Bước 5: Vận hành hỗ trợ học viên và bảo trì học liệu
  - Thiết lập kênh hỏi đáp (Forum/Q&A hoặc nhóm cộng đồng) với SLA phản hồi thắc mắc chuyên môn và lỗi kỹ thuật trong vòng 24 giờ.
  - Theo dõi báo cáo tỷ lệ rơi rụng (Drop-off rate) theo từng bài học hàng tháng để quay sửa lại các video có tỷ lệ thoát cao.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Thời lượng vàng video E-Learning: 5 - 10 phút/video (tuyệt đối tránh video độc thoại dài quá 20 phút không có điểm ngắt tương tác).
- Quy tắc âm thanh là số 1: Học viên có thể chấp nhận hình ảnh đơn giản nhưng sẽ thoát ngay nếu âm thanh bị rè, vang hoặc quá nhỏ.
- Quy tắc kiểm thử UAT trước khi mở bán: 100% video, file tải về, bài quiz và luồng cấp chứng chỉ phải được test thành công trên cả máy tính và điện thoại.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Quay nguyên buổi giảng offline 2 tiếng rồi cắt thô đưa lên LMS khiến học viên buồn ngủ và bỏ học ngay tuần đầu tiên.
- [!] Không kiểm tra chuẩn SCORM/xAPI trên LMS thực tế dẫn đến học viên học xong nhưng hệ thống không ghi nhận trạng thái 'Completed'.
- [!] Bỏ qua khâu xử lý âm thanh và không thiết kế giao diện thân thiện với màn hình dọc điện thoại (Mobile-first).

### Checklist đầu ra bắt buộc
- [ ] Bản đồ cấu trúc khóa học E-Learning (Course Map) chia theo chuẩn Micro-learning.
- [ ] Mẫu Kịch bản phân cảnh (Storyboard) và Bộ quy chuẩn Slide/Quay dựng Media.
- [ ] Checklist kiểm thử kỹ thuật trên LMS (UAT Checklist: phát video, quiz, điều kiện qua bài, cấp chứng chỉ, DRM).
- [ ] Quy trình vận hành hỗ trợ kỹ thuật/học thuật (SLA 24h) và theo dõi báo cáo Drop-off.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/hpe-lms-elearning-course-production.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\hpe-lms-elearning-course-production` (Windows) hoặc `~/.gemini/config/plugins/hpe-lms-elearning-course-production` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/hpe-lms-elearning-course-production/` vào `.agents/skills/hpe-lms-elearning-course-production` hoặc `.claude/skills/hpe-lms-elearning-course-production`.

### Cấu trúc tệp trong Repository
```text
hpe-lms-elearning-course-production/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/hpe-lms-elearning-course-production/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
