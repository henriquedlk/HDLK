extends RefCounted
# Adapted from the stamina and action timers in Beyond the Abyss 0.2.
var sp := 100.0
var maxsp := 100.0
var rest := 0.0
var state := ""
var timer := 0.0
var duration := 0.0
var no_hit := true
var iframes := 0.0
var hp := 100.0
func spend(amount: float) -> bool:
	if sp < amount: return false
	sp -= amount
	rest = .48
	return true
func start(act: String, t: float) -> void:
	state = act
	timer = t
	duration = t
	no_hit = true
func tick(dt: float) -> void:
	rest = maxf(0.0, rest - dt)
	iframes = maxf(0.0, iframes - dt)
	timer = maxf(0.0, timer - dt)
	if timer == 0.0: state = ""
	if rest == 0.0: sp = minf(maxsp, sp + 25.0 * dt)
func hurt(amount: float) -> bool:
	if iframes > 0.0 or hp <= 0.0: return false
	hp = maxf(0.0, hp - amount)
	iframes = .65
	return true
