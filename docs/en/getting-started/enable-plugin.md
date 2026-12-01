# Enable the Plugin

## Enable in the Editor

1. In Unreal Editor, open **Edit > Plugins**.

    ![Open the Plugin Browser from the Edit menu](../../assets/images/enable-plugin-step-01-plugin-browser.png)

2. Find `OverAnim` in the `Animation` category.

    ![Find OverAnim in the Animation category](../../assets/images/enable-plugin-step-02-find-overanim.png)

3. Enable the plugin and restart the Editor.

When including the plugin directly in a project, `Plugins/OverAnim/OverAnim.uplugin` must be below a plugin search path for that project. To package a Blueprint-only project with the plugin in its `Plugins` folder, check `OverAnim.uplugin`. If it contains `"EnabledByDefault": false`, as the 0.2.1 source download does, enabling the plugin in **Edit > Plugins** is enough: packaging builds the plugin's code. If that line is missing, for example in a copy made with BuildPlugin, first add a C++ class to the project (**Tools > New C++ Class**). Otherwise the packaged game closes at startup. See [Common Errors and Limitations](../quality/troubleshooting.md).

## Verify activation

After activation, verify the following in the Content Browser:

1. You can create an asset from **Add(+) > Over Animation > OverAnim Mesh Deformer**.

    ![Create an OverAnim Mesh Deformer asset](../../assets/images/enable-check-step-01-create-asset.png)

2. Opening the asset displays the dedicated Asset Editor with `Asset Setup`, `Bone Groups`, and `Module Stack` panels.

    ![Verify the dedicated Asset Editor](../../assets/images/enable-check-step-02-open-asset-editor.png)

3. `Over Anim Component` is available in an Actor's Components panel.

    ![Add Over Anim Component to an Actor](../../assets/images/enable-check-step-03-add-component.png)

!!! tip "If an item is missing"
    Check the plugin state in the Plugin Browser, regenerate project files if necessary, and restart the Editor. Also see [Common Errors and Limitations](../quality/troubleshooting.md) for runtime installation failures.

## Code module dependencies

When a C++ project uses `UOverAnimComponent` or `UOverAnimMeshDeformer`, add the `OverAnim` runtime module to `PrivateDependencyModuleNames` in the game module's `.Build.cs`.

Editor extensions used for asset authoring must reference `OverAnimEditor` only from an Editor module, not from a runtime game module.
