extends State


func enter(_msg := {}) -> void:
	owner.anim_player.play("movement")

func exit() -> void:
	owner.anim_player.speed_scale = 1

func physics_update(_delta: float) -> void:
	if Input.is_action_just_pressed(owner.swing_action):
		state_machine.transition_to("Swing")
		return
	
	var dir := 0
	if Input.is_action_pressed(owner.move_left_action):
		dir -= 1
		owner.anim_player.speed_scale = 1
	if Input.is_action_pressed(owner.move_right_action):
		dir += 1
		owner.anim_player.speed_scale = -1
	
	if dir == 0:
		state_machine.transition_to("Idle")
	
	owner.velocity.x = dir * owner.SPEED
	owner.velocity.z = 0
	
	owner.move_and_slide()
