# Mesh Bulge

> **공개 타입:** `UOverAnimMeshBulgeModule`  
> **헤더:** `OverAnimation/Asset/OverAnimModule.h`  
> **실행 Phase:** `Shape`

## 목적

`Mesh Bulge`는 Bone Group(본 그룹)의 표면을 움직임 또는 Runtime Signal에 따라 팽창시키는 Shape 모듈입니다. 최종 변위는 Region mask, Response 강도, `Bulge Scale`, asset의 silhouette budget 순서로 제한됩니다.

## 실행·Signal·Response 범위

| 항목 | 동작 |
| --- | --- |
| Phase | `Shape` |
| Signal | `Driver Mode`가 `Animation / Guide Motion Only`가 아닐 때만 수신합니다. |
| Response Mode | `Pulse`와 `Sustained`를 선언합니다. 다만 `Sustained`는 `Timing Driver = Automatic Six-Stage Motion`일 때만 허용됩니다. 다른 Timing Driver의 `Sustained` 요청은 모듈에서 `Pulse`로 처리됩니다. |
| Automatic Six-Stage Motion | 호환됩니다. 자동 생성 Response의 기본 timing role은 `Volume`이며, 기본 설정은 Anticipation/Recoil/Settle 비활성, Overshoot만 활성입니다. |
| Driver Mode | `Animation / Guide Motion Only`는 pose/guide motion만, `Runtime Signal Only`는 Signal만, `Motion and Signal (Maximum)`은 둘 중 큰 강도, `Signal Gated Motion`은 motion 강도와 Signal 강도를 곱해 사용합니다. |

## 공개 Enum

### `EOverAnimMeshBulgeDriverMode`

`DriverMode`의 `BlueprintType` enum입니다. 선택값은 motion 입력의 계산 여부와 Response Rule Signal의 수락 여부를 함께 결정합니다.

| C++ 값 | Editor UI | 의미 |
| --- | --- | --- |
| `MotionOnly` | `Animation / Guide Motion Only` | pose 또는 guide motion만으로 intensity를 계산합니다. Signal/Response 요청은 지원하지 않습니다. |
| `SignalOnly` | `Runtime Signal Only` | pose-derived motion을 계산하지 않고 Signal intensity만 사용합니다. Motion 및 Collision Trigger Details는 숨겨집니다. |
| `MotionAndSignal` | `Motion and Signal (Maximum)` | motion intensity와 Signal intensity 중 큰 값을 최종 intensity로 사용합니다. |
| `SignalGatedMotion` | `Signal Gated Motion` | motion intensity에 active Signal response intensity를 곱합니다. Signal이 활성화되지 않으면 motion 출력도 0이 됩니다. |

### `EOverAnimMeshBulgeMotionSource`

`MotionSource`가 사용하는 `BlueprintType` enum입니다. `DriverMode != SignalOnly`일 때만 입력으로 사용됩니다.

| C++ 값 | Editor UI | 의미 |
| --- | --- | --- |
| `SourcePose` | `Source Animation Pose` | 원본 animation pose에서 motion을 측정합니다. 앞선 procedural Dynamics 결과는 입력에서 제외됩니다. |
| `SimulatedGuide` | `Simulated Guide Motion` | 앞 단계의 simulated guide transform에서 motion을 측정합니다. Shape 입력이 순차 geometry input을 제공해야 합니다. |

### `EOverAnimMeshBulgeThresholdType`

`ThresholdType`이 사용하는 `BlueprintType` enum입니다. `DriverMode != SignalOnly`일 때 Speed 또는 Acceleration 측정값을 intensity로 바꾸는 방식을 선택합니다.

| C++ 값 | Editor UI | 의미 |
| --- | --- | --- |
| `Normalize` | `Range Map (Recommended)` | 최소 threshold에서 0, 최대 threshold에서 1이 되는 연속 intensity를 만듭니다. |
| `FilterCut` | `Threshold Gate` | 최소 threshold를 넘는지 여부로 이진 accent를 만듭니다. |

### `EOverAnimMeshBulgeVelocityType`

`MeshBulgeVelocityType`이 사용하는 `UENUM`입니다. `DriverMode != SignalOnly`일 때 `Speed` 및 `Acceleration` threshold의 물리 단위를 결정합니다.

| C++ 값 | 의미 |
| --- | --- |
| `LinearVelocity` | control point의 선형 속도와 선형 가속도를 사용합니다. `Speed`는 `cm/s`, `Acceleration`은 `cm/s²`로 해석됩니다. |
| `AngularVelocity` | control point의 각속도와 각가속도를 사용합니다. `Speed`는 `deg/s`, `Acceleration`은 `deg/s²`로 해석됩니다. |

### `EOverAnimMeshBulgeMotionDriver`

`MotionDriver`가 사용하는 `BlueprintType` enum입니다. `DriverMode != SignalOnly`일 때 어떤 threshold 쌍을 읽을지 정합니다.

| C++ 값 | Editor UI | 의미 |
| --- | --- | --- |
| `Speed` | `Speed` | `MinSpeed`와 `MaxSpeed`로 motion intensity를 계산합니다. |
| `Acceleration` | `Acceleration` | `AccelerationMinThreshold`와 `AccelerationMaxThreshold`로 motion intensity를 계산합니다. |

### `EOverAnimMeshBulgeDistributionMode`

`DistributionMode`가 사용하는 `BlueprintType` enum입니다. motion intensity가 Region 안에서 공간적으로 분배되는 방식을 정합니다.

| C++ 값 | Editor UI | 의미 |
| --- | --- | --- |
| `Uniform` | `Uniform` | Region 전체에 동일한 shape strength를 적용합니다. `Focus Bone`과 `Distribution Exponent`는 사용하지 않습니다. |
| `TerminalTaper` | `Terminal Taper` | focus bone 방향의 skeleton chain을 따라 shape strength를 증가시키는 profile을 사용합니다. |
| `Focal` | `Focal` | focus bone을 중심으로 component-space 거리 기반 peak와 falloff를 계산합니다. Focal radius 관련 속성이 활성화됩니다. |

### `EOverAnimMeshBulgeResponse`

`Response`가 사용하는 `UENUM`입니다. 최종 spatial response curve를 선택합니다.

| C++ 값 | 의미 |
| --- | --- |
| `Linear` | spatial weight를 선형으로 적용합니다. |
| `SmoothStep` | spatial weight의 시작·끝 기울기를 부드럽게 만드는 smooth-step curve를 적용합니다. |

## Details 속성

`Module ID`, `Module Name`, `Enabled`, `Order Within Module Phase`는 Module Stack에서 관리하거나 Details customization에서 숨겨지므로 아래 표에는 포함하지 않습니다. `Input Composition`은 상속된 Details 노출 속성입니다.

### `Macro`

| UI 이름 | C++ 속성 | 기본값·단위·범위 | 변경 영향과 상호작용 |
| --- | --- | --- | --- |
| `Strength` | `Strength` | `1.0`, 단위 없음, `0.1–5.0` | 편집 확정 시 현재 `BulgeScale`에 knob 이동 비율을 곱합니다. `Bulge Scale`의 하한은 `0.0`입니다. |
| `Sensitivity` | `Sensitivity` | `1.0`, 단위 없음, `0.1–5.0` | 현재 `Motion Driver`에 따라 threshold 쌍과 `Motion Intensity Dead Zone`을 변경합니다. `Speed`에서는 `Min Speed`에 역비율, `Max Speed`에 비율을 적용하고 `Max Speed >= Min Speed + 1`을 유지합니다. `Acceleration`에서는 현재 구현상 `Acceleration Min Threshold`에 비율, `Acceleration Max Threshold`에 역비율을 적용하고 `Max >= Min + 1`을 유지합니다. Dead Zone에는 역비율을 적용해 `0–1`로 clamp합니다. |
| `Snap` | `Snap` | `1.0`, 단위 없음, `0.1–5.0` | `Intensity Attack Rate`에 knob 비율을, `Motion Smoothing Rate`에 같은 비율의 `0.7925`승을 적용합니다. 둘 다 `0.0` 아래로 내려가지 않습니다. |
| `Settle` | `Settle` | `1.0`, 단위 없음, `0.1–5.0` | `Intensity Release Rate`에 knob 역비율을 적용합니다. 값이 `0.0` 아래로 내려가지는 않습니다. |
| `Focus` | `Focus` | `1.0`, 단위 없음, `0.1–5.0` | `Distribution Mode`에 따라 적용 대상이 달라집니다. `Uniform`에서는 아무 Details 속성도 변경하지 않습니다. `Terminal Taper`에서는 `Distribution Exponent`를 비율로 높이고 `Root Influence`를 이동량만큼 낮춥니다. `Focal`에서는 `Distribution Exponent`를 높이고 `Focal Radius` 및 `Focal Radius Ratio`에 역비율을 적용합니다. |
| `Directionality` | `Directionality` | `1.0`, 단위 없음, `0.1–5.0` | `Directional Bias`를 knob span 이동량으로 조정하고 `0–1`에 clamp합니다. |

`PreviousStrength` 등 `Previous*` 값은 knob delta 계산을 위한 직전 커밋 상태이며 `Details`에 노출되지 않습니다.

### `OverAnim | Driver`

| UI 이름 | C++ 속성 | 기본값·단위·범위 | 변경 영향과 상호작용 |
| --- | --- | --- | --- |
| `Driver Mode` | `DriverMode` | `Motion and Signal (Maximum)` | motion/Signal 입력의 사용 여부와 결합 방식을 정합니다. `Runtime Signal Only`이면 `OverAnim | Motion` 및 `OverAnim | Collision Trigger` 카테고리가 숨겨집니다. `Animation / Guide Motion Only`는 Signal Response를 받지 않습니다. |

### `OverAnim | Motion`

| UI 이름 | C++ 속성 | 기본값·단위·범위 | 표시 조건·변경 영향 |
| --- | --- | --- | --- |
| `Threshold Type` | `ThresholdType` | `Range Map (Recommended)` | `Driver Mode != Runtime Signal Only`일 때 표시됩니다. `Range Map`은 최소·최대 사이를 연속 값으로 변환하고, `Threshold Gate`는 최소 threshold를 넘으면 이진 accent를 만듭니다. |
| `Motion Source` | `MotionSource` | `Source Animation Pose` | 같은 표시 조건입니다. `Source Animation Pose`는 upstream procedural dynamics를 제외하고, `Simulated Guide Motion`은 Spring/Follow Through 결과를 사용합니다. 후자는 sequential geometry input을 요구합니다. |
| `Mesh Bulge Velocity Type` | `MeshBulgeVelocityType` | `LinearVelocity` | 같은 표시 조건입니다. `LinearVelocity`는 선형 단위, `AngularVelocity`는 각도 단위를 선택합니다. `Min/Max Speed`와 acceleration threshold의 단위 해석이 함께 바뀝니다. |
| `Motion Driver` | `MotionDriver` | `Speed` | 같은 표시 조건입니다. `Speed`는 `Min/Max Speed`를, `Acceleration`은 `Acceleration Min/Max Threshold`를 사용합니다. |
| `Min Speed` | `MinSpeed` | `50.0 cm/s`, `>= 0` | motion-only 표시 조건 및 `Motion Driver = Speed`일 때 표시됩니다. 이 값 아래의 motion은 procedural bulge를 만들지 않습니다. `AngularVelocity`에서는 `deg/s`로 해석됩니다. |
| `Max Speed` | `MaxSpeed` | `500.0 cm/s`, `>= 1` | 위와 같은 조건입니다. 이 값에서 procedural bulge가 최대치에 도달합니다. 런타임과 Macro 모두 `Min Speed + 1` 이상이 되도록 보정합니다. |
| `Acceleration Min Threshold` | `AccelerationMinThreshold` | `400.0`, `>= 0` | motion-only 및 `Motion Driver = Acceleration`일 때 표시됩니다. 이 값 아래의 가속도는 procedural bulge를 만들지 않습니다. 선형은 `cm/s²`, 각도는 `deg/s²`입니다. |
| `Acceleration Max Threshold` | `AccelerationMaxThreshold` | `4000.0`, `>= 1` | 위와 같은 조건입니다. 이 값에서 procedural bulge가 최대치에 도달합니다. Macro 적용 때 `Min + 1` 이상이 보장됩니다. |
| `Motion Smoothing Rate` | `MotionSmoothingRate` | `12.0 s⁻¹`, `>= 0` | motion-only일 때 표시됩니다. threshold mapping 전에 적용되는 low-pass filter 비율입니다. `0`이면 즉시 반영됩니다. `Snap`이 이 값도 변경합니다. |
| `Motion Intensity Dead Zone` | `MotionIntensityDeadZone` | `0.01`, `0–1` | motion-only일 때 표시됩니다. 정규화 강도가 이 값보다 낮으면 `0`으로 만듭니다. `Sensitivity`가 이 값에 역비율로 작용합니다. |
| `Measurement Basis` | `MeasurementBasis` | `Auto` | motion-only일 때 표시됩니다. Region motion의 scale 기준을 선택합니다. `Auto`, character/locomotion height, region span/bounds/chain, average bone length, absolute unit을 선택할 수 있습니다. |

### `OverAnim | Distance`

| UI 이름 | C++ 속성 | 기본값·단위·범위 | 표시 조건·변경 영향 |
| --- | --- | --- | --- |
| `Root Influence` | `DistanceWeight` | `0.0`, `0–1` | Region root에서의 bulge influence입니다. Motion Sample Bone에서 full strength가 되며 그 자손은 full strength입니다. `Terminal Taper`에서 `Focus` Macro가 이 값을 변경합니다. |
| `Distribution Exponent` | `DistributionExponent` | `1.5`, `>= 0.1` | `Distribution Mode != Uniform`일 때 표시됩니다. terminal/focal distribution의 공간 falloff 모양을 정합니다. 값은 motion intensity가 아니라 spatial profile에만 영향을 줍니다. `Focus` Macro가 이 값을 변경합니다. |

### `OverAnim | Shape`

| UI 이름 | C++ 속성 | 기본값·단위·범위 | 표시 조건·변경 영향 |
| --- | --- | --- | --- |
| `Bulge Scale` | `BulgeScale` | `1.0`, `>= 0` | Region mask와 Response intensity 뒤에 적용되는 기하 팽창량입니다. `Strength` Macro가 이 값에 곱셈으로 작용합니다. |
| `Distribution Mode` | `DistributionMode` | `Terminal Taper` | `Uniform`은 Region 전체에 같은 shape strength를, `Terminal Taper`는 focus bone 방향 skeleton chain을 따라 증가하는 profile을, `Focal`은 focus bone에서의 component-space 거리 기반 peak를 사용합니다. `Uniform` 외 모드는 유효한 focus bone을 해석하지 못하면 effect가 비활성화됩니다. |
| `Focus Bone` | `FocusBoneName` | `None` | `Distribution Mode != Uniform`일 때 표시됩니다. `None`이면 Bone Group의 Motion Sample Bone을 사용합니다. 지정한 bone 또는 대체 Motion Sample Bone이 control point에서 해석되지 않으면 해당 effect는 실행되지 않습니다. |
| `Focal Radius Calibration Mode` | `FocalRadiusCalibrationMode` | `Character Relative` | `Distribution Mode = Focal`일 때 표시됩니다. `Character Relative`, `Region Relative`, `Absolute` 중 focal radius의 보정 기준을 정합니다. 다음 두 radius 필드의 표시 조건을 결정합니다. |
| `Focal Radius` | `FocalRadius` | `30.0 cm`, `>= 0.1` | `Focal`이며 calibration mode가 `Region Relative`가 아닐 때 표시됩니다. `Absolute`에서는 raw distance, `Character Relative`에서는 character scale을 곱한 authored distance입니다. `Focus` Macro는 이 값에 역비율을 적용합니다. |
| `Focal Radius Ratio` | `FocalRadiusRatio` | `0.5`, `>= 0.01`, UI 최대 `2.0` | `Focal`이며 calibration mode가 `Region Relative`일 때 표시됩니다. focal reference radius에 대한 비율이며, reference size가 유효하지 않으면 runtime은 `Focal Radius × Character Scale`로 fallback합니다. `Focus` Macro는 이 값에 역비율을 적용합니다. |
| `Intensity Attack Rate` | `IntensityAttackRate` | `24.0 s⁻¹`, `>= 0` | 상승 bulge intensity의 smoothing rate입니다. `0`이면 상승 motion을 즉시 적용합니다. `Snap` Macro가 이 값을 변경합니다. |
| `Intensity Release Rate` | `IntensityReleaseRate` | `8.0 s⁻¹`, `>= 0` | 하강 bulge intensity의 smoothing rate입니다. `Settle` Macro가 역비율로 변경합니다. |
| `Directional Bias` | `DirectionalBias` | `0.65`, `0–1` | `0`은 radial expansion을, `1`은 motion axis에 수직인 평면 방향만의 expansion을 뜻합니다. `Directionality` Macro가 이 값을 변경합니다. |
| `Response` | `Response` | `SmoothStep` | spatial response curve입니다. `Linear` 또는 `SmoothStep`을 선택합니다. |

### `OverAnim | Mask`

| UI 이름 | C++ 속성 | 기본값·단위·범위 | 변경 영향 |
| --- | --- | --- | --- |
| `Include Descendant` | `bIncludeDescendant` | `true` | focal/terminal shape profile에서 focus bone의 descendants를 포함할지 결정합니다. |

### `OverAnim | Collision Trigger`

| UI 이름 | C++ 속성 | 기본값·단위·범위 | 표시 조건·변경 영향 |
| --- | --- | --- | --- |
| `Enable Collision Trigger` | `bEnableCollisionTrigger` | `false` | motion-only일 때 표시됩니다. 켜면 motion target은 trigger 결과로 gate됩니다. `Trigger Bone`이 `None`이면 현재 구현은 gate를 열어 둡니다. |
| `Trigger Bone` | `TriggerBoneName` | `None` | trigger가 켜진 motion-only 상태에서 표시됩니다. 이 Bone Group 내부 control point의 motion을 검사 대상으로 찾습니다. 못 찾으면 collision gate가 적용되지 않습니다. |
| `Trace Length` | `TraceLength` | `200.0 cm`, `>= 0` | 같은 표시 조건입니다. 초기화 때 `Trigger Distance`의 상한으로 사용됩니다. 현재 `PerformMotionTriggerTrace()` 구현은 이 길이로 ray를 cast하지 않고 origin에서 sphere overlap을 수행하므로 overlap 결과 자체에는 반영되지 않습니다. |
| `Trigger Distance` | `TriggerDistance` | `100.0 cm`, `>= 0` | 같은 표시 조건입니다. 초기화 때 `Trace Length` 이하로 clamp됩니다. 현재 sphere-overlap 구현에서는 hit 거리 판정에 사용되지 않습니다. |
| `Sphere Radius` | `SphereRadius` | `10.0 cm`, `>= 0` | 같은 표시 조건입니다. 현재 runtime collision check가 `Trigger Collision Channel`로 수행하는 sphere overlap 반지름입니다. |
| `Trigger Collision Channel` | `TriggerCollisionChannel` | `WorldStatic` | 같은 표시 조건입니다. sphere overlap의 collision channel입니다. |
| `Draw Debug Trace` | `bDrawDebugTrace` | `false` | 같은 표시 조건입니다. debug build에서 현재 overlap sphere를 그립니다. |

### `OverAnim` (상속)

| UI 이름 | C++ 속성 | 기본값·단위·범위 | 변경 영향 |
| --- | --- | --- | --- |
| `Input Composition` | `CompositionMode` | `Additive Offset` | `Additive Offset`은 이전 compose 결과에 displacement를 더하고, `Re-Skinning`은 현재 control-point transform을 기준으로 모듈을 다시 평가합니다. |

## Response Rule 전용 파라미터

`UOverAnimMeshBulgeModule`의 Module Response struct는 `FOverAnimMeshBulgeResponseParameters`입니다.

| UI 이름 | C++ 속성 | 기본값·단위·범위 | 영향 |
| --- | --- | --- | --- |
| `Intensity Scale` | `IntensityScale` | `1.0`, `>= 0` | resolved response magnitude에 곱한 뒤 `Max Intensity`로 clamp합니다. |
| `Max Intensity` | `MaxIntensity` | `3.0`, `>= 0` | `Intensity Scale` 적용 뒤의 signal intensity 상한입니다. `Bulge Scale` 및 Region displacement budget 적용 전의 제한입니다. |
| `One-Shot Decay Rate` | `DecayRate` | `8.0 s⁻¹`, `>= 0` | `Pulse` Signal intensity에 적용하는 지수 감쇠율입니다. `Sustained` automatic response는 envelope를 따라가므로 이 감쇠를 사용하지 않습니다. |

Signal 요청은 유효한 Mesh Component, 양수이고 finite인 resolved magnitude, 음수가 아닌 위 Response 파라미터, 그리고 모두 `>= 0`인 Attack/Hold/Release envelope를 요구합니다. `DirectionWS`가 finite이면 component space 방향으로 변환해 shape direction에 사용하며, 유효하지 않거나 영이면 signal intensity는 처리되지만 방향은 zero입니다.

## 안전·성능·검증

- `Signal Gated Motion`은 signal gate용 motion history를 control point 수와 pre-roll 길이에 따라 유지합니다. 자동 motion phase 기반 sustained response일 때 motion phase tempo에서 pre-roll 시간을 계산합니다.
- `Simulated Guide Motion`은 sequential geometry input을 요구합니다. 이 조건을 충족하지 않으면 Shape source의 upstream procedural 결과를 일관되게 사용하지 못합니다.
- `Distribution Mode != Uniform`에서 `Focus Bone` 또는 대체 Motion Sample Bone을 해석하지 못하면 warning을 기록하고 effect가 비활성화됩니다.
- Collision trigger는 매 fixed step에서 trigger control point의 motion dead zone 통과 여부를 검사하고 sphere overlap을 수행합니다. `Sphere Radius`와 channel이 collision 비용에 직접 영향을 줍니다.
- `Bulge Scale`은 `0`, `Focal Radius`는 `0.1 cm`, `Focal Radius Ratio`는 `0.01`, `Distribution Exponent`는 `0.1`보다 작게 runtime에서 사용되지 않습니다.
