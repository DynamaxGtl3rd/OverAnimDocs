# Response Rules

Response Rule(응답 규칙)은 Signal을 특정 Bone Group과 Module로 라우팅하는 계약입니다. Rule 하나는 대체로 **언제**, **어느 Region**, **어느 Module**, **어떤 강도·시간 곡선**으로 효과를 낼지를 정의합니다.

## Rule 구성

| 항목 | 설명 |
| --- | --- |
| `Signal Name` | 이 Rule이 받는 Signal 이름입니다. |
| `Bone Group Name` | 대상 Region입니다. |
| `Module Name` | 대상 Module입니다. Signal을 지원하는 Module이어야 합니다. |
| `Response Set Name` | Rule을 묶어 켜고 끄거나 강도를 조절할 Response Set입니다. |
| `Priority`, `Slot Name` | 동시에 실행되는 Response의 우선순위와 슬롯을 조절합니다. |
| `Blend Weight` | 최종 응답 강도에 곱해지는 Rule 가중치입니다. |

Rule 이름과 활성 Response Rule 이름은 고유해야 합니다. Rule이 가리키는 Signal, Bone Group, Module 이름 중 하나라도 비어 있으면 계약 검증에서 오류가 납니다.

## Activation Policy

`Activation Policy`로 Rule이 반응할 입력 출처를 좁힐 수 있습니다.

- `Always`
- `Notify Activation Channel`
- `Actor Tag`
- `Manual Only`
- `Motion Only`
- `Anim Notify Only`
- `Gameplay Event Only`

## Pulse와 Sustained

- `Pulse`: Attack → Hold → Release Envelope를 한 번 재생합니다.
- `Sustained`: 활성 상태 또는 Automatic Six-Stage Motion을 계속 추적합니다.

`Response Envelope`의 `Attack Time`, `Hold Time`, `Release Time`은 모두 0 이상이고, 합계는 0보다 커야 합니다.

## Automatic Six-Stage Motion

`Timing Driver`를 `Automatic Six-Stage Motion`으로 두면 다음 여섯 단계에 맞춰 Response를 재생합니다.

`Starting Pose → Anticipation → Action → Overshoot → Recoil → Settle Pose`

Automatic Six-Stage Motion의 단계별 설정, 생성 조건, Rule/Module 호환성은 [Response Types API](../api/response-types.md)에 정리되어 있습니다.
