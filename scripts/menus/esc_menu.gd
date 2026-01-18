extends Control


func _ready() -> void:
	hide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		visible = !visible
		if visible:
			get_tree().set_pause(true)
			return
		get_tree().set_pause(false)


func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_to_menu_button_pressed() -> void:
	get_tree().set_pause(false)
	get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")

func _on_resume_button_pressed() -> void:
	get_tree().set_pause(false)
	hide()

func _on_controls_button_pressed() -> void:
	$ControlsMenu.show()


func _on_button_hover() -> void:
	$HoverAudio.play()
