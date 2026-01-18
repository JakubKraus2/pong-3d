extends Area3D


@export var score: Label3D
@export var score_owner: CharacterBody3D


func _on_body_entered(body: Node3D) -> void:
	score.goal()
	Global.goal.emit()
	await get_tree().create_timer(1.0).timeout
	check_win()

func check_win():
	if score.score >= Global.score_to_win:
		Global.game_finished.emit(score_owner.name)
