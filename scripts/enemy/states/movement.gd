extends State


func enter(_msg := {}) -> void:
	owner.anim_player.play("movement")

func exit() -> void:
	owner.anim_player.speed_scale = 1

func physics_update(_delta: float) -> void:
	var ball = owner.ball
	var dir := 0
	var distance_z = ball.global_position.z - owner.global_position.z
	var distance_x = ball.global_position.x - owner.global_position.x
	
	if distance_x < -0.1:
		dir = -1
		owner.anim_player.speed_scale = 1
	elif distance_x > 0.1:
		dir = 1
		owner.anim_player.speed_scale = -1
	else:
		dir = 0
	
	# Idle if not moving
	if dir == 0:
		state_machine.transition_to("Idle")
	
	# If ball is close enought then swing
	if abs(distance_x) < 1.0 and abs(distance_z) < 2.5:
		state_machine.transition_to("Swing")
		return
	
	owner.velocity.x = dir * owner.speed
	owner.velocity.z = 0
	owner.move_and_slide()
