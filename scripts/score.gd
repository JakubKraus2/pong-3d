extends Label3D

var score = 0

func _ready() -> void:
	text = str(score)

func goal():
	score += 1
	text = str(score)
