# Sample Maps

OverAnim includes two sample maps. Every character in them uses the same `Over Anim Component` and `OverAnim Mesh Deformer` assets that you create in your own project. Open the assets named on each station to see how that result is built.

The maps work in any project after you enable the plugin. They do not need project input settings or template content.

## Find the maps

In the Level Editor, open **Tools > OverAnim**:

- **Open Overview Sample Map** and **Open Combat Sample Map** open a map directly. If the current level has unsaved changes, the editor asks you to save them first.
- **Show Samples in Content Browser** turns on **Show Plugin Content** and goes to the samples folder.

To find them by hand, open **Settings** in the Content Browser, enable **Show Plugin Content**, and open `Plugins > OverAnim Content > Content > Samples`.

| Map | Path |
| --- | --- |
| Overview | `Samples/Demo/Overview_Map` |
| Combat | `Samples/Variant_Combat/Lvl_Combat` |

## Overview_Map

Press **Play**. Every station loops its animation, so you can watch each one without triggering anything.

| Key | Action |
| --- | --- |
| `W` `A` `S` `D` | Move |
| Mouse | Look |
| `Space` | Jump |
| Left mouse button | Drag a slider on a module panel |
| Mouse wheel | Slow motion down / up |
| `R` | Reset time dilation |

### Stations

| Station | What it shows | Assets to open |
| --- | --- | --- |
| Landing: BEFORE / AFTER | The same landing animation without and with OverAnim. | `Demo/OverAnim/OA_SuperheroLanding` |
| BEFORE / AFTER | An attack combo as authored, and the same combo with OverAnim applied. | `Demo/OverAnim/OA_AttackCombo_AutoRegions` |
| 02 Module Breakdown | One module per character: `B2 Bulge`, `B3 Spring`, `B4 Follow Through` and `B5 Smear`. Together they build the AFTER result. Drag the panel sliders to change the module values while the animation plays. | `Demo/OverAnim/OA_MM03_Bulge_All`, `OA_MM03_Spring_All1`, `OA_MM03_FollowThroug_All`, `OA_MM03_Smear_All` |
| Animation Routing | `Auto`: Regions compete for the automatic motion stages. `Selected`: each attack drives a chosen Region (01 right arm, 02 left arm, 03 foot). | `Demo/OverAnim/OA_AttackCombo_AutoRegions`, `OA_AttackCombo_SelectedRegions_Demo` |

Slow motion is useful here: the stages of each response are easier to follow at a lower time scale.

### How the stations loop

- Most characters play a looping Animation Sequence in Single Node mode. With `Treat Animation Loops as New Actions` on (the default), each repeat starts a new action, so the effects play on every cycle.
- The combo characters use the `OverAnim Demo Montage Loop` component. It plays the combo Montage and links its sections in a loop, so each attack is a Montage Section change and starts a new action. Select a combo character and check the component to see which Montage it plays.

## Lvl_Combat

A small arena based on the Third Person template's Combat variant. The player character, the enemy and the dummies use OverAnim, so hits, combos and reactions show the effects in gameplay.

| Key | Action |
| --- | --- |
| `W` `A` `S` `D` · Mouse | Move · Look |
| Left mouse button | Combo attack |
| Right mouse button (hold) | Charged attack |
| `Space` | Jump |
| `R` | Switch the camera shoulder |

The enemy spawner on the far side of the arena spawns an enemy that approaches and attacks. The boxes break when hit.

The Combat classes are part of the plugin's `OverAnimDemo` module as `OverAnimCombat*`. They have a prefix so they do not conflict with the Third Person template's own Combat classes. The Combat sample enables the `Enhanced Input`, `StateTree` and `Gameplay StateTree` plugins.

## Use a sample setup in your project

1. Add an `Over Anim Component` to your character.
2. Set `Deformer Asset` to a copy of one of the sample deformer assets above.
3. Make sure the asset's `Target Skeleton` matches your character's Skeleton. The samples use the UE5 Mannequin skeleton.

See [Over Anim Component](../runtime/component.md) for the component settings.
