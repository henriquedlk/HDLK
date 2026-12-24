extends SceneTree

const Combat = preload("res://combat/defensive_state.gd")
var failures: int = 0

func check(condition: bool, description: String) -> void:
	if not condition:
		failures += 1
		push_error(description)

func _initialize() -> void:
	var c = Combat.new()
	check(c.begin_roll(), "Roll starts")
	check(is_equal_approx(c.sp, 75.0), "Roll costs stamina")
	check(is_zero_approx(c.resolve_hit(40.0)), "Roll grants invulnerability")
	check(not c.begin_roll(), "Cannot chain an active roll")
	c.tick(0.43)
	check(is_equal_approx(c.resolve_hit(40.0), 40.0), "Invulnerability expires")
	c.tick(1.0)
	check(c.sp > 75.0 and c.sp <= 100.0, "Stamina regenerates")
	c.set_guard(true)
	check(is_zero_approx(c.resolve_hit(40.0)), "Timed parry")
	c.tick(0.2)
	check(is_equal_approx(c.resolve_hit(40.0), 10.0), "Guard mitigates damage")
	check(is_equal_approx(c.resolve_hit(40.0, false), 40.0), "Rear hit bypasses guard")
	c.sp = 0.0
	check(not c.begin_roll(), "Insufficient stamina prevents roll")
	print("Failures: ", failures)
	quit(1 if failures else 0)
