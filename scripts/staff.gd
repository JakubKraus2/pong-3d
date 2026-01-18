extends MeshInstance3D


func _ready() -> void:
	Global.ball_hit.connect(_on_ball_hit)


func pause_anim(seconds: float = 0.15):
	owner.anim_player.set_speed_scale(0.0)
	#ball.set_process_mode(Node.PROCESS_MODE_WHEN_PAUSED)
	await get_tree().create_timer(seconds).timeout
	owner.anim_player.set_speed_scale(1.0)
	#ball.set_process_mode(Node.PROCESS_MODE_INHERIT)

func shake_camera():
	$TraumaCauser.cause_trauma()

func play_audio():
	$"../../../../BallHitAudio".play()

func _on_ball_hit():
	pause_anim()
	shake_camera()
	play_audio()
