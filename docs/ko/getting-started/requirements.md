# 요구 사항

## 지원 기준

- OverAnim 플러그인 버전: `0.1.0 Beta`
- 문서 검증 환경: Unreal Engine `5.8`
- 대상: Skeletal Mesh와 해당 Mesh의 Skeleton

!!! note "호환성 표기"
    이 문서는 UE 5.8에서 테스트한 절차를 설명합니다. 다른 엔진 버전이나 프로젝트별 Skeletal Mesh 설정은 별도로 검증하세요.

## 필수 에셋

첫 에셋을 확인하려면 다음이 필요합니다.

- `Target Skeleton`
- Skeleton과 일치하는 `Preview Mesh`
- 선택 사항인 `Preview Animation`

Preview는 Editor 전용 상태입니다. `Validate`는 Preview Mesh가 있어야 전체 계약 검증을 실행합니다.

## 런타임 적용 조건

`Apply OverAnim`이 성공하려면 다음 조건이 필요합니다.

1. `Over Anim Component`가 유효한 Skeletal Mesh를 찾을 수 있어야 합니다.
2. `Deformer Asset`의 `Target Skeleton`과 대상 Mesh Skeleton이 일치해야 합니다.
3. 에셋 계약 검증이 오류 없이 통과해야 합니다.

`Target Mesh`를 비워두면 Component는 Character의 `GetMesh()`를 우선 사용하고, 없으면 Owner에서 유효한 Skeletal Mesh Component를 찾습니다. 여러 Skeletal Mesh가 있는 Actor는 `Target Mesh`를 명시하는 편이 안전합니다.

## 문서 사이트 요구 사항

문서를 수정하거나 로컬에서 보는 경우에는 Python과 PowerShell이 필요합니다.

`Overanimation\Docs`에서 `install-docs.ps1`으로 고정 의존성을 설치하고, `serve-docs.ps1`으로 로컬 사이트를 실행합니다.

정확히 고정된 도구 버전은 `Overanimation/Docs/requirements.txt`에 있습니다. 빌드 결과는 `Plugins/OverAnim/Documentation/`에 생성됩니다.
