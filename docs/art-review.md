# Existing playable cathedral art review

**Implemented baseline (retained).** This controller-first art walkthrough predates the dimension-shift pivot and remains playable without modification. Keyboard and mouse are alternatives; the Mobile renderer supports the tablet workflow. Dimensions, bindings and movement values are provisional. No art imports or add-ons are required. It has no combat or shifting; the [proposed new prototype](scope.md#cathedral-shift-prototype) is separate and awaits approval.

## Run on the tablet

1. Download the [project ZIP](https://github.com/FatherNoTimeGames/Hard-Time-Elsewhere/archive/refs/heads/main.zip) and extract it into a writable folder in Documents. Pair the controller.
2. In Godot 4's project manager, choose **Import** and select the extracted [project.godot](../project.godot). Let the first import finish. Use landscape and keep the game window in focus.
3. Press **Run Project**. The [art review](../game/review/art_review.tscn) starts beneath the balcony at the blue entrance. The doors mark the limits of this room.

The initial viewport is 1280 × 720 and expands for other aspect ratios. Use the Mobile renderer first. If the device has trouble running it, try Compatibility and record the renderer when comparing colors. See Godot's [renderer guide](https://docs.godotengine.org/en/stable/tutorials/rendering/renderers.html) and [Android editor notes](https://docs.godotengine.org/en/stable/tutorials/editor/using_the_android_editor.html).

## Controls

| Action | Controller (Xbox labels) | Keyboard and mouse |
| --- | --- | --- |
| Walk and strafe | Left stick, analog | WASD |
| Look | Right stick | Mouse |
| Inspect slowly | Hold LB | Hold Shift |
| Switch neutral and torchlit light | Y (top) | L |
| Return to entrance and face down the aisle | X (left) | R |
| Hide or show the guide | Start / Menu | H |
| Release or capture pointer | No pointer needed | Esc or left click |

The guide follows controller connection status. On Android, click in the game with a mouse to capture it. There are no virtual sticks. Bindings live in **Project Settings → Input Map**.

## First pass

Walk down the aisle and check the seam where the path meets the medallion. Compare lighting from the same spot. Face the red exit, turn left from the medallion and take the stairs toward the exit. Cross the upper landing and walk to the middle of the long gallery. Stand at the rail to see the whole centerpiece. Return down the other stairs. Watch for shimmer at a distance, repeated damage patterns, camera bumps and stick drift.

**Try one adjustment.** Open the main scene and select **Player**. Set **Turn Degrees Per Second** from 160 to 120, save and run again. The controller response curve, deadzones, inversion, walking speed, slow speed, acceleration, eye height and mouse sensitivity are also on Player. Set FOV on **Eyes** in [walker.tscn](../game/player/walker.tscn).

## Replace the art

Use the shared materials in [game/cathedral/materials](../game/cathedral/materials). Drop a PNG into the project, open a material, set **Albedo → Texture** and save. Use these three materials for separate floor tests.

| Material | One repeat | Area |
| --- | --- | --- |
| [flagstone.tres](../game/cathedral/materials/flagstone.tres) | 2 × 2 m | All side tiles |
| [aisle.tres](../game/cathedral/materials/aisle.tres) | 2 × 2 m | Center path |
| [medallion.tres](../game/cathedral/materials/medallion.tres) | 4 × 4 m | Single centerpiece |

The planes use the whole image by default. For a patch on a sheet, set **UV1 → Scale** to patch size divided by sheet size and **Offset** to the top-left pixel divided by sheet size. A 64 × 64 patch beginning at (64, 0) on a 256 × 256 sheet uses scale (0.25, 0.25, 1) and offset (0.25, 0, 0). Watch for neighboring pixels at a distance. A cropped PNG is the simplest test if an atlas bleeds. Keep mipmaps for standalone textures and try nearest filtering with mipmaps.

**Confirmed production workflow:** create modular architectural pieces and small graybox scale/assembly studies in Blockbench, then build and revise the remainder of the level layout in Godot. Keep the existing scale provisional until playtested; use reusable scenes with separate art and collision so art replacement does not invalidate gameplay. Use 16 Blockbench units per meter as the initial scale. A 32-unit tile spans 2 m. The room is 18 × 24 m with a 3 m balcony and a 2 m player capsule. Check a single piece at eye level before exporting the full set.

- Open [pillar.tscn](../game/cathedral/pillar.tscn) to change every pillar. Instance the GLB under **Art** and hide the placeholder meshes. Keep the root origin at floor level. Allow 2.7 m to the underside of the gallery.
- [Floor](../game/cathedral/floor.tscn), [stairs](../game/cathedral/stair.tscn) and [balcony](../game/cathedral/balcony.tscn) each have a separate **Collision** body. Keep imported art free of extra colliders. If the footprint changes, adjust the matching shapes and retest the route. The stair ramp keeps camera movement smooth.
- Reuse [cathedral.tscn](../game/cathedral/cathedral.tscn) independently of the review controls. Adjust both environments and the starting preset in [lighting.tscn](../game/review/lighting.tscn). The eight local lights have shadows disabled for the initial tablet test.

## Regression check

Run from the repository root with Godot 4 on the command line.

```sh
godot --headless --import
godot --headless --fixed-fps 60 --script game/tests/walkthrough.gd
```

The [test](../game/tests/walkthrough.gd) uses synthetic input and real physics. It checks the default tuning and layout. Rerun before changing defaults, then revisit any expected timings if tuning changes. Tablet performance, physical input, pointer capture and rendered lighting require a hands-on pass.
