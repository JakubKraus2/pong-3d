extends CharacterBody3D


@onready var speed: float = Global.enemy_speed
@export var ball: CharacterBody3D

@onready var anim_player: AnimationPlayer = $AnimationPlayer
