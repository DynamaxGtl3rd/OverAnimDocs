# OverAnim Documentation Site

[Open OverAnim Documentation](https://dynamaxgtl3rd.github.io/OverAnimDocs/)

이 저장소는 `OverAnim` Unreal Engine 플러그인의 사용자 문서 원본과 GitHub Pages 배포 설정을 포함합니다.
로컬 빌드 결과는 버전 관리하지 않는 `site/` 폴더에 생성됩니다.

## 언어 정책

- 기본 경로(`/`)는 영어이며 한국어 문서는 `/ko/`에서 제공합니다.
- 문서 상단의 언어 전환 메뉴에서 현재 페이지의 영어/한국어 버전으로 이동할 수 있습니다.
- 플러그인 UI, Blueprint 노드, C++ 타입, 속성명은 번역하지 않습니다.
- 영어 원본은 `docs/en/`, 한국어 번역본은 `docs/ko/`에 같은 파일 구조로 보관합니다.

## Windows에서 미리 보기와 빌드

PowerShell에서 다음을 실행합니다. 현재 PC의 PowerShell 실행 정책이 `.ps1` 직접 실행을 막는 경우에는 같은 이름의 `.cmd` 래퍼를 실행하세요.

```powershell
cd C:\Users\jungle\Desktop\OverAnimDocs
.\install-docs.ps1
.\serve-docs.ps1
```

```powershell
.\install-docs.cmd
.\serve-docs.cmd
```

`http://127.0.0.1:8000`에서 검색, 좌측 탐색, 라이트/다크 모드를 확인할 수 있습니다.

GitHub Pages와 동일한 정적 사이트는 아래 명령으로 생성합니다.

```powershell
.\build-docs.ps1
```

또는 `build-docs.cmd`를 실행합니다.

빌드는 경고를 오류로 처리하는 `mkdocs build --strict`를 사용합니다.
