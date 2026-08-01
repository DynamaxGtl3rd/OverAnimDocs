# Bone Group과 Region

Bone Group(본 그룹)은 OverAnim에서 변형 범위를 정하는 Region(리전)입니다. 각 Region은 고유한 이름, 명시적 본 목록, 계층 확장, 모듈 스택을 가집니다.

## Bone Group 만들기

1. `Bone Groups`에서 그룹을 추가하거나 기본 그룹 이름을 바꿉니다.
2. 그룹 행의 `Edit Bones`를 엽니다.
3. 영역에 포함할 본을 선택합니다.
4. `Save`로 선택을 반영합니다.

`Edit Bones`에서의 기본 조작은 다음과 같습니다.

- 좌클릭: 본 선택
- `Shift` + 좌클릭: 선택에 본 추가
- 드래그: 박스 선택
- 우클릭: Add / Remove
- `Save`: 현재 선택을 그룹에 반영

## 본 마스크와 계층 확장

| 속성 | 용도 |
| --- | --- |
| `Affected Bones` | Region에 명시적으로 포함할 본입니다. |
| `Expand Toward Root` | 선택한 본에서 부모 방향으로 범위를 넓힙니다. |
| `Expand Toward Leaves` | 선택한 본에서 자식 방향으로 범위를 넓힙니다. `-1`은 모든 하위를 뜻하므로 의도적으로만 사용합니다. |
| `Mask Policy` | Region 내부에서 본별 가중치가 0에서 Full Weight로 전환되는 방식을 정합니다. |
| `LOD Policy` | 대상 LOD에서 Region 본이 빠졌을 때 허용·경고·필수 적용 여부를 정합니다. |

`Mask Policy`의 `Zero Weight`는 `Full Weight`보다 작아야 합니다. `Falloff Mode`는 `Linear`, `SmoothStep`, `Power`를 사용할 수 있으며, `Power`는 `Falloff Exponent`로 곡선을 더 강하게 만들 수 있습니다.

## Always Enable

그룹 행의 `Always Enable`을 켜면 OverAnim Notify가 없어도 해당 Region을 계속 활성화합니다. Preview의 기본 변형을 확인할 때는 유용하지만, 런타임 비용과 의도를 고려해 필요한 Region에만 사용하세요.

## Motion Sample Bone

`Motion Sample Bone`은 Region 모션 분석의 기준 본입니다. 비워두면 OverAnim은 해석된 Region에서 가장 깊은 본을 자동으로 사용합니다. 발·손처럼 특정 본의 속도와 방향을 기준으로 반응시키려면 명시적으로 지정하는 편이 예측하기 쉽습니다.

## 카메라 가독성

각 Region에는 `Camera Readability` 관련 `View Stylization` 설정이 있습니다. Region별 허용 여부, 강도, Action Axis 소스를 설정할 수 있습니다. 이 값은 [Camera Safety · Readability](../runtime/camera.md)의 전역/Shot Override 설정과 함께 작동합니다.

!!! warning "이름과 ID"
    Region의 `GroupId`, `GroupName`은 유효하고 고유해야 합니다. 이름을 바꾼 뒤에는 Response Rule, Notify, Gameplay Code에서 참조하는 Region 이름 또는 ID를 함께 점검하세요.
