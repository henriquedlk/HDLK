extends RefCounted
## Standalone adaptation of the stamina and defensive timing in Beyond the Abyss 0.2.
var max_stamina: float = 100.0
var sp: float = 100.0
var rest: float = 0.0
var iframes: float = 0.0
var guard: float = 0.0
var guard_cd: float = 0.0
var state: String = ""
var roll_left: float = 0.0

func spend(amount: float) -> bool:
	if amount < 0.0 or sp < amount:
		return false
	sp -= amount
	rest = .48
	return true

func begin_roll(cost: float = 25.0) -> bool:
	if state == "roll" or not spend(cost):
		return false
	state = "roll"
	iframes = .31
	roll_left = .42
	return true

func set_guard(active: bool) -> void:
	if state == "roll":
		return
	if active and state != "guard":
		guard = 0.0
		state = "guard"
	elif not active and state == "guard":
		state = ""

func resolve_hit(amount: float, facing_attacker: bool = true, parryable: bool = true) -> float:
	if iframes > 0.0:
		return 0.0
	if state == "guard" and facing_attacker and parryable:
		if guard <= .19 and guard_cd <= 0.0:
			guard_cd = .29
			sp = minf(max_stamina, sp + 30.0)
			return 0.0
		if spend(amount * .5):
			return amount * .25
	return maxf(0.0, amount)

func tick(dt: float) -> void:
	dt = maxf(0.0, dt)
	iframes = maxf(0.0, iframes - dt)
	rest = maxf(0.0, rest - dt)
	guard_cd = maxf(0.0, guard_cd - dt)
	if state == "guard":
		guard += dt
	if state == "roll":
		roll_left = maxf(0.0, roll_left - dt)
		if roll_left <= 0.0:
			state = ""
	if rest <= 0.0 and state not in ["charge", "roll"]:
		sp = minf(max_stamina, sp + dt * (13.0 if state == "guard" else 39.0))
