# TRPG 빌드 스크립트 (MinGW g++). 컴파일 옵션은 여기 한 곳에만 둔다(VS Code 작업도 이 파일을 부른다).
#
# 사용법(저장소 루트에서):
#   .\build.cmd           release: dist\TRPG.exe 와 dist\Save\ 를 만든다(더블클릭으로 실행, 다른 PC 에 복사해도 됨)
#   .\build.cmd debug     debug:   build\debug\TRPG.exe 를 만든다(VS Code F5 디버깅용)
param(
    [ValidateSet('release', 'debug')]
    [string]$Mode = 'release'
)

Set-Location $PSScriptRoot

if (-not (Get-Command g++ -ErrorAction SilentlyContinue)) {
    Write-Host '실패: g++ 를 찾을 수 없습니다. MinGW(WinLibs)를 설치한 뒤 VS Code · 터미널을 다시 여세요.'
    Write-Host '  winget install --id BrechtSanders.WinLibs.POSIX.UCRT -e'
    exit 1
}

# 소스는 UTF-8 로 읽고, 문자열은 CP949 로 넣는다(원래 Visual Studio 빌드 · Save\ 파일과 같은 인코딩).
# 스택 10MB 는 원래 TRPG.vcxproj(Debug|x64)의 StackReserveSize 를 옮긴 것이다.
# -static: libstdc++ · libgcc · winpthread DLL 없이 exe 하나로 돈다(MinGW 가 없는 PC 에서도 실행).
$common = @(
    '-std=c++17',
    '-finput-charset=UTF-8',
    '-fexec-charset=CP949',
    '-Wall',
    '-static',
    '-Wl,--stack,10485760',
    'main.cpp'
)

if ($Mode -eq 'debug') {
    $out = 'build\debug\TRPG.exe'
    $flags = @('-g', '-O0')
}
else {
    $out = 'dist\TRPG.exe'
    $flags = @('-O2', '-s')
}

New-Item -ItemType Directory -Force -Path (Split-Path $out) -ErrorAction Stop | Out-Null
& g++ @common @flags -o $out
if ($LASTEXITCODE -ne 0) {
    Write-Host "실패: 컴파일 오류 (g++ 종료 코드 $LASTEXITCODE)"
    exit 1
}

if ($Mode -eq 'release') {
    # 게임은 실행한 위치의 .\Save\ 를 읽고 쓴다(없으면 게임이 새로 만들고 신규 가입부터). 저장소의 Save 를 exe 옆에 함께 둔다.
    # 이미 있으면 덮지 않는다(dist 에서 하던 게임 진행을 다시 빌드할 때 지우지 않기 위해).
    if (-not (Test-Path 'dist\Save')) {
        Copy-Item -Recurse -Path 'Save' -Destination 'dist\Save' -ErrorAction Stop
    }
}

Write-Host "완료: $out"
