# Game Development

A repository for learning game development with Godot. Contains course materials, tutorials, and small games built while exploring Godot fundamentals, GDScript, game mechanics, scenes, and assets.

## Projects

- **Foundations** – Basic Godot concepts and scripting.
- **Godot Essentials** – Scenes, nodes, and game fundamentals.
- **Dice Catcher** – A small game built while learning game mechanics.
- **Tappy Plane** – A Flappy Bird-style side scroller.
- **Angry Bird** – A physics-based slingshot game: launch animals to knock down cups.
- **Memory Madness** – A tile-matching memory card game with selectable difficulty levels.
- **Course Docs** – Learning resources, assets, and course materials.

## Concepts Covered

### Tappy Plane
- `CharacterBody2D` with manual gravity and `move_and_slide()`
- Custom input action (`jump`) handled in `_unhandled_input`
- Procedurally spawned obstacles (pipes) moved in `_physics_process`
- `Area2D` collisions: pipes kill, a "laser" gap trigger scores
- `Timer` and `VisibleOnScreenNotifier2D` + `queue_free()` for cleanup
- Scrolling parallax backgrounds
- Audio: engine pitch/volume blended with `lerpf` while rising/falling
- Autoload singletons (`GameManager`, `ScoreManager`, `SignalHub`)
- Game over by pausing the tree (`get_tree().paused`)

### Angry Bird
- `RigidBody2D` physics, impulses (`apply_central_impulse`), sleeping state detection
- `StaticBody2D` targets (cups) with `AnimationPlayer` vanish effect
- Drag-to-aim input: clamped drag vector, impulse scaling, stretch arrow indicator
- Node groups (`add_to_group`) and `class_name` type checks
- Multiple level scenes inheriting from a shared base scene (`LevelBase`)
- Custom `Resource` (`LevelScoresResource`) for best scores
- Persistence: saving/loading to `user://` with `ResourceSaver` / `ResourceLoader`
- Autoloads (`SignalHub`, `ScoreManager`), UI scenes, level select buttons
- Jolt Physics, stretch mode `expand` for responsive resolution
- Sound effects for stretch, launch, and collisions

### Memory Madness
- `Control` UI with `TextureButton` tiles and grid layouts
- Custom `Resource` classes (`LevelSetting`, `TileImageHolder`) with `@export` and computed properties
- Shuffling and random picks (`shuffle()`, `pick_random()`) for tile layout
- Match/mismatch game logic and score tracking
- Tweens (`create_tween`) for match animation (scale, rotation)
- Signal bus pattern (`SignalHub`) and `ImageManager` autoload
- Scene composition: Master, Game, Scorer, LevelButton, MemoryTile
- Shared theming with `LabelSettings` resources

### Shared Patterns Across Games
- Scene and node composition, `@onready` node references
- Signals and a global signal hub to decouple scenes
- Autoload singletons for global state
- Typed GDScript, constants, and `@export` variables
- Resources for data, themes, and saved state

## Tech Stack

- Godot Engine 4
- GDScript

## Purpose

Learning, experimenting, and building small games to improve game development skills.
