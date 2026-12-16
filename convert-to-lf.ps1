# CMD 파일이 있는 폴더를 기준으로 설정
$root = $PSScriptRoot

# 변환할 확장자
$extensions = @(".prefs", ".java", ".xml", ".properties", ".md", ".txt", ".sh", ".html", ".css", ".js", ".jsp")

# 모든 하위 폴더 검색 및 변환
Get-ChildItem -Path $root -Recurse -File -Force |
Where-Object {
    $_.Extension -in $extensions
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