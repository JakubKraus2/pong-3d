extends Node


var ball_speed: float = 8.0
var score_to_win: int = 3
var enemy_speed: float = 5.0

signal ball_hit()
signal goal()
signal game_finished(winner_name: String)
