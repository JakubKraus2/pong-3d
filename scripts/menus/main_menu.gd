extends Control


func _ready() -> void:
	$VarContainer/VBoxContainer2/BallSpeedPicker.value = Global.ball_speed
	$VarContainer/VBoxContainer2/ScoreToWinPicker.value = Global.score_to_win
	$VarContainer/VBoxContainer2/EnemySpeedPicker.value = Global.enemy_speed


func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_pv_p_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/PvPArena.tscn")

func _on_pv_ai_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/PvAIArena.tscn")


func _on_controls_button_pressed() -> void:
	$ControlsMenu.show()


func _on_ball_speed_picker_value_changed(value: float) -> void:
	Global.ball_speed = value

func _on_score_to_win_picker_value_changed(value: float) -> void:
	Global.score_to_win = int(value)

func _on_enemy_speed_picker_value_changed(value: float) -> void:
	Global.enemy_speed = value


func _on_button_hover() -> void:
	$HoverAudio.play()
