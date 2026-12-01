# 플러그인 활성화

## Editor에서 활성화

1. Unreal Editor에서 **Edit > Plugins**를 엽니다.

    ![Edit 메뉴에서 Plugin Browser 열기](../../assets/images/enable-plugin-step-01-plugin-browser.png)

2. `Animation` 카테고리에서 `OverAnim`을 찾습니다.

    ![Animation 카테고리에서 OverAnim 찾기](../../assets/images/enable-plugin-step-02-find-overanim.png)

3. 플러그인을 활성화하고 Editor를 재시작합니다.

프로젝트에 플러그인을 직접 포함하는 경우에는 `Plugins/OverAnim/OverAnim.uplugin`이 프로젝트의 플러그인 검색 경로 아래에 있어야 합니다. 플러그인을 `Plugins` 폴더에 둔 블루프린트 전용 프로젝트를 패키징하려면 `OverAnim.uplugin`을 확인합니다. 0.2.1 소스 다운로드처럼 `"EnabledByDefault": false`가 들어 있으면 **Edit > Plugins**에서 플러그인을 켜는 것으로 충분합니다. 패키징할 때 플러그인 코드도 함께 빌드됩니다. BuildPlugin으로 만든 복사본처럼 이 줄이 없으면 먼저 프로젝트에 C++ 클래스를 하나 추가합니다(**Tools > New C++ Class**). 그렇지 않으면 패키징한 게임이 시작하자마자 종료됩니다. [대표 오류와 제한 사항](../quality/troubleshooting.md)을 참고하세요.

## 활성화 확인

활성화된 뒤 Content Browser에서 다음을 확인합니다.

1. **Add(+) > Over Animation > OverAnim Mesh Deformer**로 에셋을 만들 수 있습니다.

    ![OverAnim Mesh Deformer 에셋 생성](../../assets/images/enable-check-step-01-create-asset.png)

2. 생성한 에셋을 열면 전용 Asset Editor에 `Asset Setup`, `Bone Groups`, `Module Stack` 패널이 보입니다.

    ![생성한 에셋의 전용 Asset Editor 확인](../../assets/images/enable-check-step-02-open-asset-editor.png)

3. Actor의 Components 패널에서 `Over Anim Component`를 추가할 수 있습니다.

    ![Actor에 Over Anim Component 추가](../../assets/images/enable-check-step-03-add-component.png)

!!! tip "문제가 있을 때"
    항목이 나타나지 않으면 Plugin Browser에서 상태를 다시 확인하고, 프로젝트 파일을 다시 생성하거나 Editor를 재시작한 뒤 확인하세요. 런타임 설치 오류는 [대표 오류와 제한 사항](../quality/troubleshooting.md)도 참고하세요.

## 코드 모듈 의존성

C++ 프로젝트에서 `UOverAnimComponent` 또는 `UOverAnimMeshDeformer`를 사용한다면 게임 모듈의 `.Build.cs`의 `PrivateDependencyModuleNames`에 `OverAnim` 런타임 모듈을 추가합니다.

에셋 저작용 Editor 확장 코드는 런타임 게임 모듈이 아니라 Editor 모듈에서만 `OverAnimEditor`를 참조해야 합니다.
