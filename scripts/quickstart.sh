#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="364"
SKILL_SLUG="hpe-lms-elearning-course-production"
REPO_URL="https://github.com/vbc-official/hpe-lms-elearning-course-production.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Đề cương khóa học (Syllabus)" "Danh sách học phần, bài học, mục tiêu đầu ra và tài liệu chuyên môn gốc từ giảng viên (SME)."
  printf '  - %s: %s\n' "Nền tảng LMS sử dụng" "Tên hệ thống (Moodle, Canvas, Teachable, Hệ thống nội bộ) và chuẩn tương thích (MP4, SCORM, H5P, xAPI)."
  printf '  - %s: %s\n' "Nguồn lực sản xuất Media" "Thiết bị quay phim/âm thanh, phần mềm dựng/tương tác (Articulate Storyline, Camtasia, Canva) và nhân sự biên tập."
  printf '  - %s: %s\n' "Chính sách bảo mật học liệu" "Yêu cầu chống tải lậu video (DRM, Watermark động), giới hạn thiết bị đăng nhập và thời hạn truy cập khóa học."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bản đồ cấu trúc khóa học E-Learning (Course Map) chia theo chuẩn Micro-learning."
  printf '%s\n' "2. [ ] Mẫu Kịch bản phân cảnh (Storyboard) và Bộ quy chuẩn Slide/Quay dựng Media."
  printf '%s\n' "3. [ ] Checklist kiểm thử kỹ thuật trên LMS (UAT Checklist: phát video, quiz, điều kiện qua bài, cấp chứng chỉ, DRM)."
  printf '%s\n' "4. [ ] Quy trình vận hành hỗ trợ kỹ thuật/học thuật (SLA 24h) và theo dõi báo cáo Drop-off."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Chia nhỏ cấu trúc bài học theo chuẩn Micro-learning"
  printf '   - %s\n' "Cắt nhỏ mỗi bài giảng thành các video đơn vị 5-10 phút (mỗi video giải quyết đúng 1 khái niệm hoặc 1 thao tác kỹ năng)."
  printf '   - %s\n' "Xen kẽ giữa các video là hoạt động tương tác nhanh: câu hỏi trắc nghiệm 2-3 câu, bài tập kéo thả H5P hoặc tình huống thực hành."
  printf '%s\n' "2. Viết kịch bản phân cảnh (Storyboard) và chuẩn bị Slide"
  printf '   - %s\n' "Soạn Storyboard chi tiết gồm 3 cột: Thời lượng - Lời thoại (Audio Script) - Hình ảnh/Chữ hiển thị (Visual/On-screen text)."
  printf '   - %s\n' "Thiết kế Slide tinh giản theo nguyên tắc Mayer: tối đa 30-40 chữ/slide, ưu tiên sơ đồ trực quan, cỡ chữ lớn dễ đọc trên màn hình điện thoại."
  printf '%s\n' "3. Quay dựng, xử lý âm thanh và đóng gói chuẩn SCORM/LMS"
  printf '   - %s\n' "Kiểm soát chất lượng âm thanh sạch (không tạp âm, âm lượng chuẩn -14 LUFS), hình ảnh 1080p và gắn phụ đề tiếng Việt cho người học."
  printf '   - %s\n' "Xuất bản gói học liệu (MP4 + PDF/Worksheet hoặc gói SCORM 1.2/xAPI) và kiểm tra dung lượng tải mượt trên mạng di động 4G."
  printf '%s\n' "4. Cấu hình khóa học, điều kiện hoàn thành và phân quyền trên LMS"
  printf '   - %s\n' "Thiết lập thứ tự mở khóa tuần tự (Prerequisites), điều kiện hoàn thành từng bài (xem >= 80-90% thời lượng video và đạt >= 70-80% điểm quiz)."
  printf '   - %s\n' "Cấu hình cấp Chứng nhận hoàn thành (Certificate) tự động, bật Watermark mã học viên và kiểm thử toàn bộ luồng học bằng tài khoản học viên thử nghiệm (QA Test)."
  printf '%s\n' "5. Vận hành hỗ trợ học viên và bảo trì học liệu"
  printf '   - %s\n' "Thiết lập kênh hỏi đáp (Forum/Q&A hoặc nhóm cộng đồng) với SLA phản hồi thắc mắc chuyên môn và lỗi kỹ thuật trong vòng 24 giờ."
  printf '   - %s\n' "Theo dõi báo cáo tỷ lệ rơi rụng (Drop-off rate) theo từng bài học hàng tháng để quay sửa lại các video có tỷ lệ thoát cao."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Thời lượng vàng video E-Learning: 5 - 10 phút/video (tuyệt đối tránh video độc thoại dài quá 20 phút không có điểm ngắt tương tác)."
  printf '  * %s\n' "Quy tắc âm thanh là số 1: Học viên có thể chấp nhận hình ảnh đơn giản nhưng sẽ thoát ngay nếu âm thanh bị rè, vang hoặc quá nhỏ."
  printf '  * %s\n' "Quy tắc kiểm thử UAT trước khi mở bán: 100% video, file tải về, bài quiz và luồng cấp chứng chỉ phải được test thành công trên cả máy tính và điện thoại."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
