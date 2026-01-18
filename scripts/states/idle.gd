extends State


func enter(_msg := {}) -> void:
	owner.velocity = Vector3.ZERO
	owner.anim_player.play("idle")

func physics_update(_delta: float) -> void:
	if Input.is_action_just_pressed(owner.swing_action):
		state_machine.transition_to("Swing")
		return
	elif Input.is_action_pressed(owner.move_right_action) || Input.is_action_pressed(owner.move_left_action):
		state_machine.transition_to("Movement")
