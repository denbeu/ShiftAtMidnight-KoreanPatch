$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$names = 'Car Database','Dialogue','ID Database','Misc Text'
$suffix = ' SIMPLIFIED CHINESE.json'

# 게임 폴더 찾기: 이 패치 폴더의 상위 폴더 또는 패치 폴더 자체
$cands = @((Split-Path $here -Parent), $here)
$sa = $null
foreach ($c in $cands) {
  $p = Join-Path $c 'ShiftAtMidnight_Data\StreamingAssets'
  if (Test-Path -LiteralPath $p) { $sa = $p; break }
}
if (-not $sa) {
  Write-Host '게임 폴더를 찾지 못했습니다.' -ForegroundColor Red
  Write-Host 'KoreanPatch 폴더를 ShiftAtMidnight.exe 가 있는 폴더 안에 넣고 다시 실행하세요.'
  exit 1
}
Write-Host "대상: $sa"

# 원본 백업 (이미 백업이 있으면 덮어쓰지 않음)
$bk = Join-Path $here 'backup'
New-Item -ItemType Directory -Force $bk | Out-Null
foreach ($n in $names) {
  $src = Join-Path $sa ($n + $suffix)
  $dst = Join-Path $bk ($n + $suffix)
  if ((Test-Path -LiteralPath $src) -and -not (Test-Path -LiteralPath $dst)) {
    Copy-Item -LiteralPath $src -Destination $dst
    Write-Host "백업: $n"
  }
}

# 한국어 파일 복사
foreach ($n in $names) {
  Copy-Item -LiteralPath (Join-Path $here ('files\' + $n + $suffix)) -Destination (Join-Path $sa ($n + $suffix)) -Force
  Write-Host "설치: $n"
}
Write-Host ''
Write-Host '설치 완료! 게임 설정에서 언어를 중국어 간체(Simplified Chinese / 简体中文)로 바꾸면 한국어로 표시됩니다.' -ForegroundColor Green
