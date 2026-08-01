# Bone Scaler

`UOverAnimBoneScalerModule`은 bone velocity로 skeletal transform scale을 바꾸는 Dynamics Phase의 advanced module입니다. Target bone의 descendant, socket, attachment 위치까지 영향을 전파할 수 있습니다. 설정은 `OverAnimation/Asset/OverAnimModule.h`에 선언되어 있으며, 이 페이지는 OverAnim `0.1.0 Beta` / UE 5.8 기준입니다.

## 목적

선택한 bone의 속도를 bone-local scale delta로 변환하고, 그 결과를 target bone transform에 적용합니다. 이 module은 surface displacement가 아니라 skeletal proportion을 변경합니다. `Overwrite Bone Transform`이 켜져 있으면 변경된 parent transform을 descendant control point에 전파합니다.

## 실행·Response 호환성

| 항목 | 동작 |
| --- | --- |
| Module Phase | `Dynamics` |
| Signal 지원 | `Driver Mode`가 `Automatic Motion`이 아닐 때만 지원합니다. |
| Response Mode | `Pulse`, `Sustained`를 지원합니다. |
| Automatic Six-Stage Motion | `Sustained` response를 사용합니다. 기본 profile은 Anticipation·Recoil·Settle 비활성, Overshoot strength `0.25`이며 Action은 기본 `1.0`을 유지합니다. timing role은 `Shape`입니다. |
| Response parameter type | `FOverAnimBoneScalerResponseParameters` |

`Automatic Motion`은 velocity-derived scale을 response 없이 사용합니다. `Signal Gated Motion`은 active response weight를 velocity-derived scale multiplier로 사용하고, `Automatic + Signal Boost`는 그 multiplier를 기존 `1`에 더합니다.

## 공개 Enum

### `EOverAnimProceduralMotionDriverMode`

`DriverMode`가 사용하는 `BlueprintType` enum입니다. velocity-derived scale과 Signal Response weight의 결합 방식을 정합니다.

| C++ 값 | Editor UI | 의미 |
| --- | --- | --- |
| `MotionOnly` | `Automatic Motion` | velocity-derived scale만 사용합니다. `SupportsSignals()`가 거짓이므로 Response 요청을 수락하지 않습니다. |
| `SignalGatedMotion` | `Signal Gated Motion` | velocity-derived scale에 active response weight를 곱합니다. response가 없으면 output multiplier는 0입니다. |
| `MotionWithSignalBoost` | `Automatic + Signal Boost` | velocity-derived scale을 유지하고 active response weight를 기본 multiplier 1에 더합니다. |

### `EOverAnimTransformBufferSpace`

`VelocitySpace`가 재사용하는 `BlueprintType` enum입니다. 이름은 transform buffer에도 쓰이지만 Bone Scaler에서는 source bone velocity의 측정 기준을 정합니다.

| C++ 값 | Editor UI | 의미 |
| --- | --- | --- |
| `Local` | `Component Space` | 현재 control point의 component-space linear velocity를 사용합니다. |
| `World` | `World Space` | 현재·이전 component world transform에서 world velocity를 계산한 뒤 component space로 되돌립니다. `bUseComponentScale`이 그 변환에서 scale을 반영할지 정합니다. |

## Details 레이아웃

Asset Editor의 기본 `Simple` 레이아웃은 `Macro`와 자산 공통 `Master Effect Intensity`만 표시합니다. 아래 표는 Layout을 `Details`로 전환했을 때 표시되는 속성의 실제 category 순서입니다. Module Stack이 관리하는 `ModuleId`, `ModuleName`, 활성화 상태, phase 순서는 Details에서 숨겨집니다. `PreviousStrength`, `PreviousRange`은 Macro 변경량을 보관하는 내부 상태이며 표시되지 않습니다.

### 공통 및 자산 강도

| UI 이름 | C++ 속성 | 기본값 / 단위 / 범위 | 영향 | 표시 조건 | 연동 |
| --- | --- | --- | --- | --- | --- |
| Input Composition | `CompositionMode` | `Additive Offset`; `Additive Offset` / `Re-Skinning` | `Additive Offset`은 이 module의 displacement를 현재 합성 결과에 더하고, `Re-Skinning`은 현재 control-point transform 기준으로 평가합니다. | `Details` 레이아웃 | 모든 Module에 공통입니다. 같은 Phase 안에서의 실행 순서는 Module Stack이 관리합니다. |
| Master Effect Intensity | `UOverAnimMeshDeformer::MasterEffectIntensity` | `1.0`; 최소 `0`, UI 상한 `3` | velocity-to-scale gain에 곱해지는 asset 공통 강도입니다. | Simple·Details 모두, <code>OverAnim&#124;Intensity</code> row | response request weight에는 직접 곱하지 않고, 매 tick의 `ScalePerVelocity`에 곱해집니다. |

### Macro

| UI 이름 | C++ 속성 | 기본값 / 단위 / 범위 | 영향 | 표시 조건 | 연동 |
| --- | --- | --- | --- | --- | --- |
| Strength | `Strength` | `1.0`; `0.1`–`5.0` | velocity를 scale로 바꾸는 gain을 비율 조정합니다. | 항상 | `Axis Mask`는 바꾸지 않습니다. 동일한 곱에 Axis Mask까지 함께 바꾸면 gain이 두 번 적용되므로 Macro 대상에서 제외됩니다. |
| Range | `Range` | `1.0`; `0.1`–`5.0` | final bone scale cap을 additive 이동합니다. | 항상 | Macro 적용 시 `Max Scale`은 `1.0` 아래로 내려가지 않습니다. 직접 Details 입력의 허용 최소값은 별도로 `0`입니다. |

#### Macro가 실제로 바꾸는 값

| Macro | 변경 대상 | 변경 방식 | 적용 전제 |
| --- | --- | --- | --- |
| `Strength` | `ScalePerVelocity` | `NudgeRatio`, 가중치 `1.0`; Macro 경로의 최소값은 `0.00001` | 항상 |
| `Range` | `MaxScale` | `NudgeSpan`, span `2.0`; Macro 경로의 최소값은 `1.0` | 항상 |

### OverAnim | Activation

| UI 이름 | C++ 속성 | 기본값 / 단위 / 범위 | 영향 | 표시 조건 | 연동 |
| --- | --- | --- | --- | --- | --- |
| Driver Mode | `DriverMode` | `Automatic + Signal Boost` | `Automatic Motion`은 velocity-derived scale만 사용합니다. `Signal Gated Motion`은 response weight가 없으면 output multiplier가 `0`이 됩니다. `Automatic + Signal Boost`는 base multiplier `1`에 response weight를 더합니다. | 항상 | `Automatic Motion`은 Response Rule 요청을 거부합니다. 나머지 mode는 `Pulse`와 `Sustained`를 지원합니다. |

### OverAnim

| UI 이름 | C++ 속성 | 기본값 / 단위 / 범위 | 영향 | 표시 조건 | 연동 |
| --- | --- | --- | --- | --- | --- |
| Target Bones | `BoneMask` | 빈 배열 | skeletal scale을 적용할 source bone 목록입니다. | `Details` 레이아웃 | 유효한 bone이 없으면 tick과 render proxy가 output을 만들지 않습니다. Automatic Six-Stage Motion response를 생성하려면 `None`이 아닌 bone이 하나 이상 있어야 합니다. |
| Overwrite Bone Transform | `bOverwriteBoneTransform` | `true` | scale이 적용된 target bone의 descendant control point를 새 parent transform으로 다시 계산합니다. | 항상 | 켜면 child bone과 socket/attachment 위치가 함께 이동합니다. 꺼지면 mask에 직접 지정된 bone만 바뀝니다. |

### OverAnim | Velocity

| UI 이름 | C++ 속성 | 기본값 / 단위 / 범위 | 영향 | 표시 조건 | 연동 |
| --- | --- | --- | --- | --- | --- |
| Velocity Space | `VelocitySpace` | `Component Space` | scale을 구동할 source bone velocity의 측정 기준입니다. `Component Space`는 control point의 linear velocity를 사용하고, `World Space`는 현재·이전 component world transform에서 velocity를 다시 계산합니다. | 항상 | `World Space`를 선택하면 `Use Component Scale`이 편집 가능해집니다. |
| Use Component Scale | `bUseComponentScale` | `true` | world velocity를 component space로 되돌릴 때 component scale을 반영할지 선택합니다. | `Velocity Space = World Space`; 다른 경우 read-only | `true`면 `InverseTransformVector`, `false`면 `InverseTransformVectorNoScale`을 사용합니다. |
| Apply Bone Scale to Velocity | `bUseBoneScale` | `false` | component-space velocity를 bone space로 바꿀 때 현재 bone scale을 반영할지 선택합니다. | 항상 | `true`면 `InverseTransformVector`, `false`면 `InverseTransformVectorNoScale`을 사용합니다. 이후 absolute velocity가 scale delta의 입력이 됩니다. |

### OverAnim | Scale

| UI 이름 | C++ 속성 | 기본값 / 단위 / 범위 | 영향 | 표시 조건 | 연동 |
| --- | --- | --- | --- | --- | --- |
| Axis Mask | `AxisMask` | `(1, 1, 1)`; 각 성분 최소 `0` | velocity-derived scale을 적용할 local X/Y/Z 축별 weight입니다. | 항상 | runtime은 음수 성분을 `0`으로 정리합니다. `Uniform Scale`이 켜져도 mask가 `0`인 축은 변경하지 않습니다. |
| Scale Per Velocity | `ScalePerVelocity` | `0.01`; 최소 `0` | bone-space absolute velocity를 skeletal scale delta로 환산하는 gain입니다. | 항상 | 실제 delta는 `abs(VelocityBS) × AxisMask × ScalePerVelocity × Master Effect Intensity × MotionScaleMultiplier`입니다. `Strength` Macro가 비율 변경합니다. |
| Uniform Scale | `bUnifyAxis` | `false` | mask가 켜진 축들의 scale delta를 그중 가장 큰 delta로 통일합니다. | 항상 | `Axis Mask`가 axis별 값을 먼저 만든 뒤 이 옵션이 통일합니다. mask가 `0`인 축에는 delta를 넣지 않습니다. |
| Max Scale | `MaxScale` | `3.0`; 최소 `0` | final current bone scale의 각 성분 upper cap입니다. | 항상 | runtime은 각 축을 `min(current scale + delta, Max Scale)`로 제한합니다. `Range` Macro는 이 값을 `1.0` 이상 범위에서 additive 변경합니다. |

## Response Rule 파라미터와 입력 조건

Response Rule의 `Module Response at 100%`에는 `FOverAnimBoneScalerResponseParameters`가 사용됩니다.

| UI 이름 | C++ 속성 | 기본값 / 단위 / 범위 | 영향 | 적용 조건 | 연동 |
| --- | --- | --- | --- | --- |
| Motion Scale Strength at Full Response | `MotionScaleStrengthAtMax` | `1.0`; `0`–`1` | response가 최대일 때 velocity-derived skeletal scaling에 사용할 weight입니다. | `Driver Mode`가 `Automatic Motion`이 아님 | resolved magnitude × 이 값을 `0`–`1`로 clamp하여 response weight로 저장합니다. `Axis Mask`와 `Scale Per Velocity`를 대체하지 않습니다. |

Response request는 다음 조건을 모두 충족해야 합니다.

- `Driver Mode`가 `Automatic Motion`이 아니고, `FOverAnimBoneScalerResponseParameters`가 Rule에 있어야 합니다.
- `Motion Scale Strength at Full Response`와 `ResolvedMagnitude`는 유한해야 하며 parameter는 `0`–`1` 범위여야 합니다.
- Response envelope의 Attack, Hold, Release time은 모두 유한한 `0` 이상이어야 합니다. Response weight state가 `Pulse` 또는 `Sustained` weight를 관리합니다.
- direction, contact point, contact normal, mesh component는 request 수락 조건이 아닙니다.

Automatic Six-Stage Motion response를 만들려면 Module이 활성 상태이고 이름이 있으며, `Driver Mode`가 Signal을 허용하고 `Target Bones`에 `None`이 아닌 bone이 하나 이상 있어야 합니다.

## 제한·성능·Validation

### 안전 제한

- 이 module은 skeletal transform을 직접 바꾸므로 `Overwrite Bone Transform`이 켜지면 descendant transform뿐 아니라 socket과 attachment 위치도 바뀝니다.
- `Max Scale`은 upper cap입니다. `0`으로 직접 입력하면 runtime의 upper cap도 `0`이 됩니다. 반면 `Range` Macro는 `Max Scale`을 `1.0` 아래로 내리지 않습니다.
- `Axis Mask`와 `Scale Per Velocity`는 음수 scale delta를 만들지 않습니다. runtime은 velocity의 absolute value를 사용하고 Axis Mask와 gain을 최소 `0`으로 정리합니다.

### 성능 특성

- 매 fixed tick마다 mask bone을 찾아 velocity를 scale delta로 변환합니다. `Overwrite Bone Transform`이 켜져 있으면 이어서 descendant control point의 transform도 재구성합니다.
- `Target Bones`가 비어 있거나 fixed delta가 `0` 이하이면 tick은 즉시 끝납니다.
- runtime state는 `BoneMask`와 이전 component world transform을 보관합니다. transform history buffer는 사용하지 않습니다.

### Validation 및 비활성 조건

- 빈 `Target Bones`, `None`만 있는 mask, 또는 현재 build context에 하나도 resolve되지 않는 mask는 output proxy를 만들지 않습니다.
- Automatic Six-Stage Motion response를 만들 때 유효한 target bone이 하나도 없으면 생성이 거부됩니다.
- runtime은 `ScalePerVelocity`, `AxisMask`, `MaxScale`의 음수를 `0`으로 정리하지만, Details 입력에서 semantic error를 자동으로 보정하는 별도 Bone Scaler validation 오류는 없습니다.
- response가 `Signal Gated Motion`에서 `0` weight가 되면 velocity-derived scale은 계산 결과를 적용하지 않습니다.
