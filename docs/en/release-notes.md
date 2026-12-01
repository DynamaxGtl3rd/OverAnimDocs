# Release Notes

## 0.2.1

0.2.1 is a bug-fix update for 0.2.0. Existing assets open without conversion. Install over 0.2.0; no asset migration is needed.

### Fixes

- **Wrong bones on some meshes.** Deformation passes apply the engine's bone buffer offset. Meshes that share the scene bone buffer no longer read another section's bones.
- **Responses cut off when a Region is disabled.** A response that is already running finishes its release, even when its Region is not set to Always Active.
- **Transform Spring residue.** A spring triggered only by a response settles back to the rest pose. A pulse on the first frame is no longer dropped.
- **Master Effect Intensity 0.** At 0, only base skinning is rendered. Simulation continues, so raising the intensity again resumes from the current state.
- **Effects stopped on looping animations.** Automatic responses restart each time a looping Animation Sequence repeats or a Montage loops as a whole. A self-looping Section stays one held action when Montage parts are separate actions (Charge). The new `Treat Animation Loops as New Actions` setting controls this and is on by default. See [Motion Analyzer](authoring/motion-analyzer.md).
- **False validation warning.** Assets whose recipes use no automatic motion stage no longer warn about missing stage responses.
- **Missing editor icons.** The Reset and options buttons show their icons in UE 5.8.
- **Log spam from the samples.** Six sample assets were saved with `Log Generated Signals` on, so PIE filled the Output Log with `LogOverAnimComponent` and `LogOverAnimRuntime` lines. It is now off in all samples, matching the default.
- **Startup warnings for unused signals.** At game start, OverAnim warned `signal ... was generated, but no Response Rule accepted it` once per character, Region and signal, even for signals no rule uses (about 90 lines on Overview_Map). The warning now appears only when a rule listens for that signal but is disabled or filtered out. Unused signals log at Verbose.
- **Sample warnings at startup.** The sample assets no longer warn at startup about disabled modules, ignored Allowed Animations, Automatic Six-Stage Motion with no listening rule, or a Trail notify with no particle system. The samples look and behave the same. A Rule whose mapping turns a small input into zero now logs at Verbose, because staying below the threshold is expected.
- **Pose snapshot warning on the first frame.** `OverAnim requires an external pose snapshot` no longer appears on the first frame, before the first pose arrives. It now appears only when no pose arrives for 30 samples in a row.

### Samples

- The sample maps work in any project. **Tools > OverAnim** in the Level Editor opens them. See [Sample Maps](getting-started/samples.md).
- Overview_Map characters loop their demo animations, and each station has a caption.
- The Overview player pawn defines its own input (WASD, mouse, Space).
- Lvl_Combat is a small playable arena. Its classes are part of the plugin as `OverAnimCombat*`.
- The plugin enables `Enhanced Input`, `StateTree` and `Gameplay StateTree`, which the Combat sample needs.

### Installation

- A Blueprint-only project with the 0.2.1 source download in its `Plugins` folder packages once the plugin is enabled in **Edit > Plugins**. A copy without `"EnabledByDefault": false` in `OverAnim.uplugin`, such as a BuildPlugin package, still needs a C++ class in the project. See [Common Errors and Limitations](quality/troubleshooting.md).
