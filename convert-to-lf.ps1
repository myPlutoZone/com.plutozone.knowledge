# CMD 파일이 있는 폴더를 기준으로 설정
$root = $PSScriptRoot

# 제외할 하위 폴더명
$excludeFolders = @(".git", "node_modules", "target", "build", "dist")

# 변환할 확장자
$extensions = @(".prefs", ".java", ".xml", ".properties", ".md", ".txt", ".sh", ".html", ".htm", ".css", ".js", ".jsp", ".sql", ".json", ".ts", ".tsx")

# 모든 하위 폴더 검색 및 변환
Get-ChildItem -Path $root -Recurse -File -Force |
Where-Object {
    $file = $_
    $isExcluded = $false

    # 제외할 폴더 확인
    foreach ($folder in $excludeFolders) {

        $excludePath = Join-Path $root $folder

        if (
            $file.FullName.StartsWith(
                $excludePath + [System.IO.Path]::DirectorySeparatorChar,
                [System.StringComparison]::OrdinalIgnoreCase
            )
        ) {
            $isExcluded = $true
            break
        }
    }

    # 제외 폴더가 아니고 지정된 확장자인 파일만 선택
    (-not $isExcluded) -and ($file.Extension -in $extensions)

} |
ForEach-Object {
    try {
        $file = $_.FullName

        $content = [System.IO.File]::ReadAllText($file)
        $content = $content -replace "`r`n", "`n"

        [System.IO.File]::WriteAllText(
            $file,
            $content,
            [System.Text.UTF8Encoding]::new($false)
        )

        Write-Host "Converted: $file" -ForegroundColor Green
    }
    catch {
        Write-Host "Failed: $($_.FullName)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "All folders processing completed."