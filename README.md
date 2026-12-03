# TRPG

Windows 콘솔에서 방향키 · Enter 로 하는 텍스트 RPG(C++). VS Code + MinGW g++ 로 빌드한다.

## 처음 한 번

1. 컴파일러(MinGW g++, gdb 포함) 설치. 설치 후 VS Code · 터미널을 다시 연다(PATH 반영).

   ```powershell
   winget install --id BrechtSanders.WinLibs.POSIX.UCRT -e
   ```

2. VS Code 로 이 폴더를 연다. 추천 확장 `C/C++`(ms-vscode.cpptools)을 설치한다(F5 디버깅에 필요).

## 빌드 · 실행

| 하려는 것 | VS Code | 터미널(저장소 루트) |
|---|---|---|
| 실행 파일 만들기 | `Ctrl+Shift+B` | `.\build.cmd` |
| 디버깅(gdb) | `F5` | `.\build.cmd debug` 후 `build\debug\TRPG.exe` |

- 실행 파일은 `dist\TRPG.exe` 이고, 옆에 `dist\Save\` 가 함께 만들어진다. 게임은 실행한 위치의 `Save\` 를 읽고 쓰므로
  다른 PC 로 옮길 때는 `dist` 폴더째 옮긴다(진행 중인 게임도 함께 옮겨짐). 다시 빌드해도 이미 있는 `dist\Save\` 는 덮지 않는다.
- `Save\` 가 없는 곳에서 실행하면(예: `build\debug\TRPG.exe` 더블클릭) 그 자리에 `Save\` 를 새로 만들고 신규 가입부터 시작한다.
- F5 디버깅은 저장소 루트의 `Save\` 를 쓴다(게임을 하면 이 파일들이 바뀐다).
- 컴파일 옵션은 `build.ps1` 한 곳에만 있다.

## 인코딩

소스 파일은 UTF-8 이다. 게임 안 문자열과 `Save\` 파일은 원래 Visual Studio 빌드와 같은 CP949 로 맞춘다
(`-fexec-charset=CP949`, 시작할 때 콘솔 코드 페이지를 949 로 설정).
