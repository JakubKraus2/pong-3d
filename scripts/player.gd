extends CharacterBody3D


const SPEED = 6.0

@export var move_left_action: String
@export var move_right_action: String
@export var swing_action: String

@onready var anim_player: AnimationPlayer = $AnimationPlayer
