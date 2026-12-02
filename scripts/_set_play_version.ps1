$pubPath = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) "..\pubspec.yaml"
$pub = [System.IO.File]::ReadAllText($pubPath)

if ($pub -notmatch "version:\s*(\d+\.\d+\.\d+)\+(\d+)") {
    Write-Host "  [HATA] pubspec.yaml icinde 'version: X.Y.Z+N' bulunamadi!"
    exit 1
}

$curName = $matches[1]
$curCode = [int]$matches[2]
$nextCode = $curCode + 1

Write-Host "  Mevcut pubspec surumu : $curName+$curCode"
Write-Host ""

$inputCode = Read-Host "  Yeni versionCode (Enter = $nextCode)"
if ([string]::IsNullOrWhiteSpace($inputCode)) {
    $newCode = $nextCode
} elseif ($inputCode -match '^\d+$' -and [int]$inputCode -gt 0) {
    $newCode = [int]$inputCode
    if ($newCode -le $curCode) {
        Write-Host "  [UYARI] $newCode <= $curCode. Google Play daha yuksek versionCode ister."
        $confirm = Read-Host "  Yine de devam edilsin mi? (e/h)"
        if ($confirm -notin @('e', 'E', 'y', 'Y')) {
            Write-Host "  Iptal edildi."
            exit 1
        }
    }
} else {
    Write-Host "  [HATA] versionCode pozitif tam sayi olmali!"
    exit 1
}

$inputName = Read-Host "  Yeni surum adi (Enter = $curName koru)"
if ([string]::IsNullOrWhiteSpace($inputName)) {
    $newName = $curName
} elseif ($inputName -match '^\d+\.\d+\.\d+$') {
    $newName = $inputName
} else {
    Write-Host "  [HATA] Surum adi X.Y.Z formatinda olmali! (ornek: 1.12.0)"
    exit 1
}

$newVer = "version: ${newName}+${newCode}"
$pub = $pub -replace "version:\s*\d+\.\d+\.\d+\+\d+", $newVer
[System.IO.File]::WriteAllText($pubPath, $pub)

Write-Host ""
Write-Host "  Guncellendi -> $newVer"
exit 0
