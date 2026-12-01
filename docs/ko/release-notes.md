# 릴리스 노트

## 0.2.1

0.2.1은 0.2.0의 버그 수정 업데이트입니다. 기존 에셋은 변환 없이 열립니다. 0.2.0 위에 설치하면 되고, 에셋 마이그레이션은 필요하지 않습니다.

### 수정

- **일부 메시에서 잘못된 본을 읽음.** 디포메이션 패스가 엔진의 본 버퍼 오프셋을 적용합니다. 씬 본 버퍼를 공유하는 메시가 더 이상 다른 섹션의 본을 읽지 않습니다.
- **Region이 꺼지면 진행 중인 반응이 끊김.** 이미 시작된 반응은 Region이 Always Active가 아니어도 release까지 끝납니다.
- **Transform Spring 잔류.** 반응으로만 트리거된 스프링이 기본 포즈로 돌아갑니다. 첫 프레임에 들어온 pulse도 빠지지 않습니다.
- **Master Effect Intensity 0.** 0에서는 기본 스키닝만 렌더링합니다. 시뮬레이션은 계속되므로 값을 다시 올리면 현재 상태에서 이어집니다.
- **반복 애니메이션에서 효과가 멈춤.** 반복 재생되는 Animation Sequence가 되감기거나 Montage가 통째로 반복될 때마다 자동 반응이 다시 시작됩니다. Montage 부분을 별도 동작으로 나눈 경우 자기 자신으로 반복되는 Section(Charge)은 하나의 유지 동작으로 남습니다. 새 설정 `Treat Animation Loops as New Actions`로 제어하며, 기본값은 켜짐입니다. [Motion Analyzer](authoring/motion-analyzer.md)를 참고하세요.
- **잘못된 검증 경고.** 자동 동작 단계를 쓰지 않는 레시피의 에셋에서 stage response 누락 경고가 나오지 않습니다.
- **에디터 아이콘 누락.** UE 5.8에서 Reset과 옵션 버튼의 아이콘이 보입니다.
- **샘플 실행 시 로그 폭주.** 샘플 에셋 6개가 `Log Generated Signals`가 켜진 채 저장돼 있어, PIE 중 Output Log가 `LogOverAnimComponent`·`LogOverAnimRuntime` 줄로 가득 찼습니다. 이제 모든 샘플에서 기본값대로 꺼져 있습니다.
- **사용하지 않는 신호의 시작 경고.** 게임 시작 시 캐릭터·Region·신호마다 `signal ... was generated, but no Response Rule accepted it` 경고가 한 번씩 나왔습니다. 어떤 규칙도 쓰지 않는 신호까지 포함해서, Overview_Map에서 약 90줄이었습니다. 이제 그 신호를 받는 규칙이 있는데 꺼졌거나 필터에 걸린 경우에만 경고합니다. 쓰지 않는 신호는 Verbose로 기록합니다.
- **샘플 시작 경고.** 샘플 에셋이 시작할 때 꺼진 모듈, 무시되는 Allowed Animations, 받는 규칙이 없는 Automatic Six-Stage Motion, 파티클이 비어 있는 Trail 노티파이에 대해 경고하던 것을 정리했습니다. 샘플의 모습과 동작은 그대로입니다. 작은 입력이 Rule의 매핑에서 0이 되는 경우는 정상이므로 이제 Verbose로 기록합니다.
- **첫 프레임 pose snapshot 경고.** 첫 포즈가 도착하기 전인 첫 프레임에 `OverAnim requires an external pose snapshot` 경고가 나오던 것을 고쳤습니다. 이제 30번 연속으로 포즈가 오지 않을 때만 경고합니다.

### 샘플

- 샘플 맵이 어떤 프로젝트에서도 동작합니다. 레벨 에디터의 **Tools > OverAnim** 메뉴로 열 수 있습니다. [샘플 맵](getting-started/samples.md)을 참고하세요.
- Overview_Map의 캐릭터가 데모 애니메이션을 반복 재생하고, 구역마다 설명 문구가 있습니다.
- Overview 플레이어 폰이 자체 입력(WASD, 마우스, Space)을 정의합니다.
- Lvl_Combat는 직접 플레이할 수 있는 작은 아레나입니다. 관련 클래스는 플러그인에 `OverAnimCombat*`로 들어 있습니다.
- Combat 샘플에 필요한 `Enhanced Input`, `StateTree`, `Gameplay StateTree` 플러그인을 함께 켭니다.

### 설치

- 0.2.1 소스 다운로드를 `Plugins` 폴더에 둔 블루프린트 전용 프로젝트는 **Edit > Plugins**에서 플러그인을 켜면 패키징됩니다. BuildPlugin 패키지처럼 `OverAnim.uplugin`에 `"EnabledByDefault": false`가 없는 복사본은 여전히 프로젝트에 C++ 클래스가 필요합니다. [대표 오류와 제한 사항](quality/troubleshooting.md)을 참고하세요.
