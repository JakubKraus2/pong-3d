extends Control


func _ready() -> void:
	Global.game_finished.connect(_on_game_finished)
	hide()


func _on_restart_button_pressed() -> void:
	get_tree().set_pause(false)
	get_tree().reload_current_scene()

func _on_main_menu_button_pressed() -> void:
	get_tree().set_pause(false)
	get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_game_finished(winner_name: String):
	get_tree().set_pause(true)
	$Label.text = winner_name + " wins"
	show()


func _on_button_hover() -> void:
	$HoverAudio.play()
