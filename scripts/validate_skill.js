#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "364",
  "slug": "hpe-lms-elearning-course-production",
  "title": "Quy trình sản xuất khóa học E-Learning và vận hành hệ thống LMS",
  "description": "Thiết lập quy trình sản xuất bài giảng số E-Learning từ kịch bản phân cảnh (Storyboard), quay dựng Micro-learning, đóng gói chuẩn SCORM/xAPI đến cấu hình và vận hành hệ thống quản lý học tập (LMS) ổn định.",
  "category": "Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Đề cương khóa học (Syllabus)",
      "detail": "Danh sách học phần, bài học, mục tiêu đầu ra và tài liệu chuyên môn gốc từ giảng viên (SME)."
    },
    {
      "field": "Nền tảng LMS sử dụng",
      "detail": "Tên hệ thống (Moodle, Canvas, Teachable, Hệ thống nội bộ) và chuẩn tương thích (MP4, SCORM, H5P, xAPI)."
    },
    {
      "field": "Nguồn lực sản xuất Media",
      "detail": "Thiết bị quay phim/âm thanh, phần mềm dựng/tương tác (Articulate Storyline, Camtasia, Canva) và nhân sự biên tập."
    },
    {
      "field": "Chính sách bảo mật học liệu",
      "detail": "Yêu cầu chống tải lậu video (DRM, Watermark động), giới hạn thiết bị đăng nhập và thời hạn truy cập khóa học."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Chia nhỏ cấu trúc bài học theo chuẩn Micro-learning",
      "actions": [
        "Cắt nhỏ mỗi bài giảng thành các video đơn vị 5-10 phút (mỗi video giải quyết đúng 1 khái niệm hoặc 1 thao tác kỹ năng).",
        "Xen kẽ giữa các video là hoạt động tương tác nhanh: câu hỏi trắc nghiệm 2-3 câu, bài tập kéo thả H5P hoặc tình huống thực hành."
      ]
    },
    {
      "stepTitle": "Viết kịch bản phân cảnh (Storyboard) và chuẩn bị Slide",
      "actions": [
        "Soạn Storyboard chi tiết gồm 3 cột: Thời lượng - Lời thoại (Audio Script) - Hình ảnh/Chữ hiển thị (Visual/On-screen text).",
        "Thiết kế Slide tinh giản theo nguyên tắc Mayer: tối đa 30-40 chữ/slide, ưu tiên sơ đồ trực quan, cỡ chữ lớn dễ đọc trên màn hình điện thoại."
      ]
    },
    {
      "stepTitle": "Quay dựng, xử lý âm thanh và đóng gói chuẩn SCORM/LMS",
      "actions": [
        "Kiểm soát chất lượng âm thanh sạch (không tạp âm, âm lượng chuẩn -14 LUFS), hình ảnh 1080p và gắn phụ đề tiếng Việt cho người học.",
        "Xuất bản gói học liệu (MP4 + PDF/Worksheet hoặc gói SCORM 1.2/xAPI) và kiểm tra dung lượng tải mượt trên mạng di động 4G."
      ]
    },
    {
      "stepTitle": "Cấu hình khóa học, điều kiện hoàn thành và phân quyền trên LMS",
      "actions": [
        "Thiết lập thứ tự mở khóa tuần tự (Prerequisites), điều kiện hoàn thành từng bài (xem >= 80-90% thời lượng video và đạt >= 70-80% điểm quiz).",
        "Cấu hình cấp Chứng nhận hoàn thành (Certificate) tự động, bật Watermark mã học viên và kiểm thử toàn bộ luồng học bằng tài khoản học viên thử nghiệm (QA Test)."
      ]
    },
    {
      "stepTitle": "Vận hành hỗ trợ học viên và bảo trì học liệu",
      "actions": [
        "Thiết lập kênh hỏi đáp (Forum/Q&A hoặc nhóm cộng đồng) với SLA phản hồi thắc mắc chuyên môn và lỗi kỹ thuật trong vòng 24 giờ.",
        "Theo dõi báo cáo tỷ lệ rơi rụng (Drop-off rate) theo từng bài học hàng tháng để quay sửa lại các video có tỷ lệ thoát cao."
      ]
    }
  ],
  "rules": [
    "Thời lượng vàng video E-Learning: 5 - 10 phút/video (tuyệt đối tránh video độc thoại dài quá 20 phút không có điểm ngắt tương tác).",
    "Quy tắc âm thanh là số 1: Học viên có thể chấp nhận hình ảnh đơn giản nhưng sẽ thoát ngay nếu âm thanh bị rè, vang hoặc quá nhỏ.",
    "Quy tắc kiểm thử UAT trước khi mở bán: 100% video, file tải về, bài quiz và luồng cấp chứng chỉ phải được test thành công trên cả máy tính và điện thoại."
  ],
  "pitfalls": [
    "Quay nguyên buổi giảng offline 2 tiếng rồi cắt thô đưa lên LMS khiến học viên buồn ngủ và bỏ học ngay tuần đầu tiên.",
    "Không kiểm tra chuẩn SCORM/xAPI trên LMS thực tế dẫn đến học viên học xong nhưng hệ thống không ghi nhận trạng thái 'Completed'.",
    "Bỏ qua khâu xử lý âm thanh và không thiết kế giao diện thân thiện với màn hình dọc điện thoại (Mobile-first)."
  ],
  "checklist": [
    "Bản đồ cấu trúc khóa học E-Learning (Course Map) chia theo chuẩn Micro-learning.",
    "Mẫu Kịch bản phân cảnh (Storyboard) và Bộ quy chuẩn Slide/Quay dựng Media.",
    "Checklist kiểm thử kỹ thuật trên LMS (UAT Checklist: phát video, quiz, điều kiện qua bài, cấp chứng chỉ, DRM).",
    "Quy trình vận hành hỗ trợ kỹ thuật/học thuật (SLA 24h) và theo dõi báo cáo Drop-off."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
