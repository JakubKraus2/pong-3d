extends Control


func _ready() -> void:
	hide()


func _on_close_button_pressed() -> void:
	hide()

func _on_close_button_mouse_entered() -> void:
	$HoverAudio.play()
