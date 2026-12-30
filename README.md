# ECHOVERSE

An original 2D top-down sandbox RPG and colony simulation. Godot 4.7, GDScript.

**Status:** Phase 0 (foundation).

## Run

1. Install Godot 4.7 (standard build, not .NET): https://godotengine.org/download
2. In the Project Manager choose **Import**, select `project.godot`, then press F5.

## Controls

| Action | Keyboard | Gamepad |
|---|---|---|
| Move | WASD / arrows | Left stick |
| Interact | E | A |

Rebind them in Project Settings > Input Map. In-game rebinding is not built yet.

## Tests

    godot --headless --path . --import
    godot --headless --path . -s tests/run_tests.gd

The exit code is 0 when everything passes.

## Art

All sprites are original placeholders made by `tools/generate_art.py` (needs Pillow). No external assets.
