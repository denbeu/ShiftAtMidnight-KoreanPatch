$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$names = 'Car Database','Dialogue','ID Database','Misc Text'
$suffix = ' SIMPLIFIED CHINESE.json'

$cands = @((Split-Path $here -Parent), $here)
$sa = $null
foreach ($c in $cands) {
  $p = Join-Path $c 'ShiftAtMidnight_Data\StreamingAssets'
  if (Test-Path -LiteralPath $p) { $sa = $p; break }
}
if (-not $sa) {
  Write-Host '게임 폴더를 찾지 못했습니다.' -ForegroundColor Red
  exit 1
}

$bk = Join-Path $here 'backup'
$missing = $false
foreach ($n in $names) {
  $b = Join-Path $bk ($n + $suffix)
  if (Test-Path -LiteralPath $b) {
    Copy-Item -LiteralPath $b -Destination (Join-Path $sa ($n + $suffix)) -Force
    Write-Host "복원: $n"
  } else {
    Write-Host "백업 없음: $n" -ForegroundColor Yellow
    $missing = $true
  }
}
Write-Host ''
if ($missing) {
  Write-Host '일부 파일의 백업이 없습니다. Steam에서 "게임 파일 무결성 검사"를 실행하면 원본으로 복구됩니다.' -ForegroundColor Yellow
} else {
  Write-Host '제거 완료! 중국어 간체 파일이 원래대로 복원되었습니다.' -ForegroundColor Green
}
