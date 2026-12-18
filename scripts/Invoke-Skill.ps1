<#
.SYNOPSIS
PowerShell runner for standalone skill repository tax-financial-statements-closing.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/tax-financial-statements-closing'
)

$ErrorActionPreference = 'Stop'
$SkillId = '049'
$SkillSlug = 'tax-financial-statements-closing'
$RepoUrl = 'https://github.com/vbc-official/tax-financial-statements-closing.git'

$RequiredInputs = @(
    @{ Field = 'Bảng cân đối tài khoản năm'; Detail = 'Số liệu phát sinh Nợ/Có và số dư cuối kỳ của toàn bộ tài khoản từ đầu 1 đến đầu 9.' },
    @{ Field = 'Biên bản kiểm kê cuối năm'; Detail = 'Kiểm kê quỹ tiền mặt (TK 111), xác nhận số dư ngân hàng (TK 112), kiểm kê hàng tồn kho (TK 15x), TSCĐ (TK 211) và đối chiếu công nợ (TK 131, 331).' },
    @{ Field = 'Bút toán điều chỉnh cuối kỳ'; Detail = 'Phân bổ 242, khấu hao 214, trích lập dự phòng, đánh giá lại chênh lệch tỷ giá cuối năm (TK 413).' },
    @{ Field = 'Số liệu thuế quyết toán'; Detail = 'Số thuế TNDN phải nộp (TK 3334), thuế TNCN (TK 3335) và thuế GTGT (TK 133/3331).' }
)
$Checklist = @(
    'Bộ BCTC hoàn chỉnh (B01, B02, B03, B09 và Bảng cân đối tài khoản).',
    'Bộ Biên bản kiểm kê quỹ, sao kê ngân hàng 31/12, kiểm kê kho và thư xác nhận công nợ.',
    'Bảng kiểm tra chéo 15 chỉ tiêu cân đối giữa BCTC và các Tờ khai thuế năm.',
    'Thông báo tiếp nhận hồ sơ BCTC điện tử thành công từ Tổng cục Thuế.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy trình khóa sổ cuối năm và lập Bộ Báo cáo tài chính hoàn chỉnh'
            Category = 'Thuế & Kế toán Doanh nghiệp 2026'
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
