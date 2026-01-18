extends State


func enter(_msg := {}) -> void:
	owner.velocity = Vector3.ZERO
	owner.anim_player.play("swing")
	owner.anim_player.animation_finished.connect(_on_animation_finished)
	$"../../Player/Skeleton3D/Hand_R/Staff/SwingHitbox/CollisionShape3D".set_deferred("disabled", false)
	$"../../SwingAudio".play()

func exit() -> void:
	owner.anim_player.animation_finished.disconnect(_on_animation_finished)
	$"../../Player/Skeleton3D/Hand_R/Staff/SwingHitbox/CollisionShape3D".set_deferred("disabled", true)

func _on_animation_finished(_animation: String):
	state_machine.transition_to("Idle")
