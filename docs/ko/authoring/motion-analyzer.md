# Motion Analyzer

Motion Analyzer는 Animation Pose에서 의미 있는 모션 신호를 만들고, Automatic Six-Stage Motion의 타이밍을 검출합니다. 모션 기반 Response를 쓸 때만 조정하고, 게임플레이 Signal만 쓰는 에셋에는 과도한 튜닝이 필요하지 않습니다.

## 분석 대상

- Jump / Falling / Landing
- Speed Drop / Speed Burst
- Direction Change
- Acceleration
- Region별 모션과 여섯 단계 Motion Phase

기본 모션 입력은 `Animation Motion Relative to Skeleton Root`입니다. 따라서 Actor 이동이나 Root Motion보다 관절의 상대 움직임을 중심으로 봅니다. 필요한 경우 Full Final Pose 기반 측정을 선택할 수 있습니다.

## Sensitivity

`Conservative`, `Balanced`, `Sensitive`, `Custom`을 사용해 감도를 정할 수 있습니다.

- 처음에는 `Balanced`에서 Preview합니다.
- 짧은 고속 동작을 놓치면 `Sensitive`를 시도합니다.
- 흔들림이나 노이즈에 반응하면 `Conservative`로 낮춥니다.
- 프로젝트의 입력 모션 특성이 분명할 때만 `Custom` 임계값을 사용합니다.

## Grounding과 액션 경계

CharacterMovement가 있으면 Grounded 판정에 우선 사용됩니다. 없으면 ground probe와 수직 속도를 함께 사용합니다. Montage 시작/끝과 Section 전환은 새 액션의 경계로 활용할 수 있습니다.

State Machine 전환에서 모션 기준선을 새로 잡고 싶으면 런타임에서 `Start New Automatic Motion Action`을 호출합니다. 현재 자동 액션을 취소하고 기준선을 새로 잡을 때는 `Cancel Automatic Motion Action`을 사용합니다.

## Response와 연결하기

Motion Analyzer 값을 바꾼다고 기존 Rule이 자동으로 모션 Signal을 향하도록 변경되지는 않습니다. `Response Rules`에서 원하는 Signal과 `Motion Only` 또는 Automatic Six-Stage Motion 설정을 명시해야 합니다.

자동 6단계 모션은 `bEnableMotionSignals`, `bEnableRegionMotionSignals`, `bEnableRegionMotionPhaseSignal`이 모두 활성화되어야 의미가 있습니다. 이 설정의 공개 타입은 [Motion · Simulation Types](../api/motion-simulation.md)에서 확인할 수 있습니다.
