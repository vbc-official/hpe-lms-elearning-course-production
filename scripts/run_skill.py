#!/usr/bin/env python3
"""Python runner and input validator for hpe-lms-elearning-course-production."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
