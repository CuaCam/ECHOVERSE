# Architecture (Phase 0)

    core/interaction/  Interactable (usable thing), Interactor (finds the nearest)
    entities/player/   movement, facing, camera
    world/             test map and props
    ui/                HUD (presentation only)
    assets/sprites/    generated pixel art
    tools/             art generator
    tests/             headless tests

- The interactor emits `target_changed`; `test_world.gd` connects it to the HUD, so gameplay does not know about UI.
- A node's origin is where it touches the ground. `Entities` is Y-sorted, so add actors and props there.
- Physics layers: 1 world, 2 player, 3 interactable.

Folders for later systems are created when those systems are built.
