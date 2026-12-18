<#
.SYNOPSIS
PowerShell runner for standalone skill repository hpe-lms-elearning-course-production.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hpe-lms-elearning-course-production'
)

$ErrorActionPreference = 'Stop'
$SkillId = '364'
$SkillSlug = 'hpe-lms-elearning-course-production'
$RepoUrl = 'https://github.com/vbc-official/hpe-lms-elearning-course-production.git'

$RequiredInputs = @(
    @{ Field = 'Đề cương khóa học (Syllabus)'; Detail = 'Danh sách học phần, bài học, mục tiêu đầu ra và tài liệu chuyên môn gốc từ giảng viên (SME).' },
    @{ Field = 'Nền tảng LMS sử dụng'; Detail = 'Tên hệ thống (Moodle, Canvas, Teachable, Hệ thống nội bộ) và chuẩn tương thích (MP4, SCORM, H5P, xAPI).' },
    @{ Field = 'Nguồn lực sản xuất Media'; Detail = 'Thiết bị quay phim/âm thanh, phần mềm dựng/tương tác (Articulate Storyline, Camtasia, Canva) và nhân sự biên tập.' },
    @{ Field = 'Chính sách bảo mật học liệu'; Detail = 'Yêu cầu chống tải lậu video (DRM, Watermark động), giới hạn thiết bị đăng nhập và thời hạn truy cập khóa học.' }
)
$Checklist = @(
    'Bản đồ cấu trúc khóa học E-Learning (Course Map) chia theo chuẩn Micro-learning.',
    'Mẫu Kịch bản phân cảnh (Storyboard) và Bộ quy chuẩn Slide/Quay dựng Media.',
    'Checklist kiểm thử kỹ thuật trên LMS (UAT Checklist: phát video, quiz, điều kiện qua bài, cấp chứng chỉ, DRM).',
    'Quy trình vận hành hỗ trợ kỹ thuật/học thuật (SLA 24h) và theo dõi báo cáo Drop-off.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy trình sản xuất khóa học E-Learning và vận hành hệ thống LMS'
            Category = 'Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
