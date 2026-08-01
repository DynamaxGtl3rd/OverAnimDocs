# Bounds · 조명 · 성능

큰 변형, 긴 Pose History, 많은 동시 Signal은 Preview보다 실제 게임에서 더 큰 runtime 비용이 될 수 있습니다.

## Bounds와 화면 확인

변형이 Mesh Bounds 밖으로 크게 나가면 카메라와 조명 조건에서 결과가 달라질 수 있습니다. `Result`와 `Split` Preview는 변형 결과를, Camera Safety Limit과 Camera Readability Correction은 화면상 안전 제한을 각각 표시·제어합니다.

## LOD

Bone Group의 `LOD Policy`는 대상 LOD에서 Region 본이 사라질 수 있는 상황을 다룹니다.

- `Allow Inactive`: LOD에서 Region이 비활성화되어도 허용합니다.
- `Warn If Inactive`: 비활성화를 경고로 확인합니다.
- `Require Coverage`: 필요한 Region 본이 빠지면 계약 오류/경고로 다룹니다.

## Signal과 Response 예산

`Request Budget`에는 프레임별 한도가 있습니다.

- `Max Pending Signals Per Frame`
- `Max Resolved Requests Per Frame`
- `Max Active Response Slots`
- Slot Lifetime 범위

이 값은 모두 1 이상이어야 합니다. 한도를 올리면 처리 가능한 요청 수가 늘 수 있지만, 프레임 비용과 동시성도 함께 증가합니다.

## 모듈별 비용 감각

| 항목 | 비용에 영향을 주는 설정 | runtime 영향 |
| --- | --- | --- |
| Smear | `Num Frames`, `Sampling Stride`, History | Pose History 저장량은 control point 수와 함께 메모리·평가량에 영향을 줍니다. |
| Contact Dent / Impact Ripple | 동시 Contact/Ripple 수 | 요청 및 활성 ripple 수가 동시 runtime proxy 수를 제한합니다. |
| Bone Scaler | Bone/Attachment 전파 | 선택된 Bone과 attachment propagation graph가 평가 범위를 결정합니다. |
| 많은 Region | 마스크, Response, 모듈 수 | Region·Rule·Module 수가 route 해석과 평가 대상 수에 영향을 줍니다. |
| Automatic Motion | 분석 대상과 민감도 | 활성 Motion Signal과 분석 설정이 motion detection 평가량을 결정합니다. |
