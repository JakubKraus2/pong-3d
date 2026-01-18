extends State


func enter(_msg := {}) -> void:
	owner.velocity = Vector3.ZERO
	owner.anim_player.play("idle")

func physics_update(_delta: float) -> void:
	var ball = owner.ball
	if abs(ball.global_position.x - owner.global_position.x) > 0.1:
		state_machine.transition_to("Movement")
