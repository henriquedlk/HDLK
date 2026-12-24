# HDLK Defensive Combat

An early standalone GDScript module for Godot 4, associated with the Beyond the Abyss game prototype. The full game is not part of this repository.

## Integration

Copy combat/defensive_state.gd into your Godot project.

```gdscript
const DefensiveState = preload("res://combat/defensive_state.gd")
var defense = DefensiveState.new()

func _physics_process(delta: float) -> void:
    defense.tick(delta)

func receive_damage(amount: float) -> float:
    return defense.resolve_hit(amount)
```

Call begin_roll() to request a dodge and set_guard(true/false) to change guarding. The caller handles movement, animations, input, health and hit detection. Use nonnegative damage and time values.

## Tests

Run from the repository root:

```sh
godot --headless --path . --script tests/test_defensive_state.gd
```

Tests cover stamina, dodge timing, parry, guarding and rear attacks. Automated tests are configured; results should be checked in GitHub Actions. No local Godot execution has been verified.

## License and scope

MIT applies to the code and documentation published here, not to the separate full game, its assets or unpublished source. Contributions and reproducible bug reports are welcome.
