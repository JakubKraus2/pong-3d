extends CharacterBody3D


@onready var speed := Global.ball_speed
const FIXED_Y = 1.0
var direction := Vector3.ZERO

func _ready():
	Global.goal.connect(_on_goal)
	direction = Vector3(
		randf_range(-0.25, 0.25),
		0,
		randf_range(-1.0, 1.0)
	).normalized()
	
	velocity = direction * speed


func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)
	if collision:
		$WallHitAudio.play()
		var collider := collision.get_collider()
		if collider.is_in_group("bat"):
			bounce_from_bat(collision)
		else:
			velocity = velocity.bounce(collision.get_normal())
	
	global_position.y = FIXED_Y


func bounce_from_bat(collision):
	var bat = collision.get_collider()
	bat.get_child(0).disabled = true
	
	var hit_offset = (global_position.z - bat.global_position.z)
	hit_offset = clamp(hit_offset, -1.0, 1.0)
	
	var dir := Vector3(-sign(velocity.x), 0, hit_offset).normalized()
	velocity = dir * speed
	
	$ExplodeParticles.emitting = true
	Global.ball_hit.emit()


func _on_goal():
	$GoalHitAudio.play()
	$ExplodeParticles.emitting = true
	$TraumaCauser.cause_trauma()
	velocity = Vector3.ZERO
	$GPUParticles3D.hide()
	
	await $ExplodeParticles.finished
	$GPUParticles3D.restart()
	$GPUParticles3D.show()
	global_position = Vector3(0.0, FIXED_Y, 0.0)
	direction = Vector3(
		randf_range(-0.25, 0.25),
		0,
		randf_range(-1.0, 1.0)
	).normalized()
	velocity = direction * speed
