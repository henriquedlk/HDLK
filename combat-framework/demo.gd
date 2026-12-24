extends Node2D
const Combat = preload("res://combat.gd")
var player = Combat.new()
var x := 180.0
var enemy_x := 600.0
var enemy_hp := 100.0
var facing := 1.0
var enemy_timer := 0.8
var attack_down := false
var dodge_down := false
func _physics_process(dt: float) -> void:
	if Input.is_physical_key_pressed(KEY_R):
		player = Combat.new()
		x = 180.0
		enemy_x = 600.0
		enemy_hp = 100.0
		enemy_timer = .8
	player.tick(dt)
	var direction := float(Input.is_physical_key_pressed(KEY_D)) - float(Input.is_physical_key_pressed(KEY_A))
	var attack := Input.is_physical_key_pressed(KEY_J)
	var dodge := Input.is_physical_key_pressed(KEY_K)
	if player.hp > 0.0 and enemy_hp > 0.0:
		if player.state == "":
			if direction != 0.0: facing = direction
			if dodge and not dodge_down and player.spend(22.0):
				player.start("roll", .32)
				player.iframes = .32
			elif attack and not attack_down and player.spend(15.0):
				player.start("attack", .33)
			else: x += direction * 180.0 * dt
		if player.state == "roll": x += facing * 380.0 * dt
		if player.state == "attack" and player.no_hit and player.timer <= .20:
			player.no_hit = false
			if absf(enemy_x - x) <= 75.0 and (enemy_x - x) * facing >= 0.0:
				enemy_hp = maxf(0.0, enemy_hp - 21.0)
		if absf(enemy_x - x) > 52.0:
			enemy_x = move_toward(enemy_x, x, 90.0 * dt)
			enemy_timer = .8
		else:
			enemy_timer -= dt
			if enemy_timer <= 0.0:
				player.hurt(18.0)
				enemy_timer = 1.1
	attack_down = attack
	dodge_down = dodge
	x = clampf(x, 25.0, 775.0)
	queue_redraw()
func _draw() -> void:
	draw_rect(Rect2(0,0,800,450), Color("20232e"))
	draw_rect(Rect2(0,350,800,100), Color("414654"))
	var font := ThemeDB.fallback_font
	draw_string(font, Vector2(24,32), "HDLK Combat Framework | A/D Move | J Attack | K Dodge | R Reset")
	draw_string(font, Vector2(24,60), "HP %d   Stamina %d   Enemy %d" % [player.hp, player.sp, enemy_hp])
	if player.hp > 0.0:
		draw_rect(Rect2(x-14,310,28,40), Color("80c7ed") if player.iframes == 0.0 else Color("e8e8e8"))
		if player.state == "attack": draw_line(Vector2(x,325),Vector2(x+facing*70,325),Color.WHITE,4)
	if enemy_hp > 0.0:
		draw_rect(Rect2(enemy_x-16,304,32,46), Color("ffce70") if enemy_timer < .3 else Color("d65c60"))
	if player.hp <= 0.0 or enemy_hp <= 0.0:
		draw_string(font, Vector2(310,190), "Victory! Press R" if enemy_hp <= 0.0 else "Defeat. Press R")
