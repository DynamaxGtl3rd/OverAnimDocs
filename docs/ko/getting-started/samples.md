# 샘플 맵

OverAnim에는 샘플 맵이 두 개 들어 있습니다. 맵의 캐릭터는 모두 여러분이 프로젝트에서 직접 만드는 것과 같은 `Over Anim Component`와 `OverAnim Mesh Deformer` 에셋을 씁니다. 각 구역에 적힌 에셋을 열면 그 결과를 어떻게 만들었는지 볼 수 있습니다.

플러그인을 켜기만 하면 어떤 프로젝트에서도 동작합니다. 프로젝트 입력 설정이나 템플릿 콘텐츠가 필요하지 않습니다.

## 맵 찾기

레벨 에디터에서 **Tools > OverAnim** 메뉴를 엽니다.

- **Open Overview Sample Map**, **Open Combat Sample Map**: 맵을 바로 엽니다. 현재 레벨에 저장하지 않은 변경이 있으면 먼저 저장할지 묻습니다.
- **Show Samples in Content Browser**: **Show Plugin Content**를 켜고 샘플 폴더로 이동합니다.

직접 찾으려면 콘텐츠 브라우저의 **Settings**에서 **Show Plugin Content**를 켜고 `Plugins > OverAnim Content > Content > Samples`로 이동합니다.

| 맵 | 경로 |
| --- | --- |
| Overview | `Samples/Demo/Overview_Map` |
| Combat | `Samples/Variant_Combat/Lvl_Combat` |

## Overview_Map

**Play**를 누르면 모든 구역이 애니메이션을 반복 재생합니다. 따로 조작하지 않아도 각 구역을 볼 수 있습니다.

| 키 | 동작 |
| --- | --- |
| `W` `A` `S` `D` | 이동 |
| 마우스 | 시점 |
| `Space` | 점프 |
| 마우스 왼쪽 버튼 | 모듈 패널의 슬라이더 드래그 |
| 마우스 휠 | 슬로 모션 느리게 / 빠르게 |
| `R` | 시간 배율 초기화 |

### 구역

| 구역 | 보여 주는 것 | 열어 볼 에셋 |
| --- | --- | --- |
| Landing: BEFORE / AFTER | 같은 착지 애니메이션을 OverAnim 없이, 그리고 OverAnim을 적용해 보여 줍니다. | `Demo/OverAnim/OA_SuperheroLanding` |
| BEFORE / AFTER | 원본 공격 콤보와, 같은 콤보에 OverAnim을 적용한 결과입니다. | `Demo/OverAnim/OA_AttackCombo_AutoRegions` |
| 02 Module Breakdown | 캐릭터마다 모듈 하나씩 보여 줍니다: `B2 Bulge`, `B3 Spring`, `B4 Follow Through`, `B5 Smear`. 이 모듈들이 합쳐져 AFTER 결과가 됩니다. 애니메이션이 재생되는 동안 패널 슬라이더를 드래그해 값을 바꿀 수 있습니다. | `Demo/OverAnim/OA_MM03_Bulge_All`, `OA_MM03_Spring_All1`, `OA_MM03_FollowThroug_All`, `OA_MM03_Smear_All` |
| Animation Routing | `Auto`: Region들이 자동 모션 단계를 두고 경쟁합니다. `Selected`: 공격마다 지정한 Region을 움직입니다(01 오른팔, 02 왼팔, 03 발). | `Demo/OverAnim/OA_AttackCombo_AutoRegions`, `OA_AttackCombo_SelectedRegions_Demo` |

슬로 모션을 쓰면 반응이 단계별로 어떻게 진행되는지 보기 쉽습니다.

### 구역이 반복되는 방식

- 대부분의 캐릭터는 Single Node 모드로 Animation Sequence를 반복 재생합니다. `Treat Animation Loops as New Actions`가 켜져 있으면(기본값) 반복될 때마다 새 동작이 시작되므로 매 회차 효과가 나옵니다.
- 콤보 캐릭터는 `OverAnim Demo Montage Loop` 컴포넌트를 씁니다. 이 컴포넌트는 콤보 Montage를 재생하면서 섹션을 순환하도록 연결합니다. 그래서 공격마다 Montage Section이 바뀌고 새 동작이 시작됩니다. 콤보 캐릭터를 선택해 컴포넌트를 보면 어떤 Montage를 재생하는지 알 수 있습니다.

## Lvl_Combat

Third Person 템플릿의 Combat 변형을 바탕으로 한 작은 아레나입니다. 플레이어 캐릭터, 적, 더미에 OverAnim이 적용되어 있어 피격, 콤보, 반응에서 효과를 볼 수 있습니다.

| 키 | 동작 |
| --- | --- |
| `W` `A` `S` `D` · 마우스 | 이동 · 시점 |
| 마우스 왼쪽 버튼 | 콤보 공격 |
| 마우스 오른쪽 버튼(누르고 있기) | 차지 공격 |
| `Space` | 점프 |
| `R` | 카메라 좌우 전환 |

아레나 반대편의 적 스포너가 적을 만들고, 적이 다가와 공격합니다. 상자는 맞으면 부서집니다.

Combat 클래스는 플러그인의 `OverAnimDemo` 모듈에 `OverAnimCombat*`라는 이름으로 들어 있습니다. Third Person 템플릿의 Combat 클래스와 겹치지 않도록 접두사를 붙였습니다. Combat 샘플 때문에 플러그인이 `Enhanced Input`, `StateTree`, `Gameplay StateTree` 플러그인을 함께 켭니다.

## 내 프로젝트에 적용하기

1. 캐릭터에 `Over Anim Component`를 추가합니다.
2. `Deformer Asset`에 위 샘플 디포머 에셋을 복사해 지정합니다.
3. 에셋의 `Target Skeleton`이 캐릭터의 Skeleton과 같은지 확인합니다. 샘플은 UE5 Mannequin 스켈레톤을 씁니다.

컴포넌트 설정은 [Over Anim Component](../runtime/component.md)를 참고하세요.
