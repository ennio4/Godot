extends CharacterBody2D

const SPEED = 400.0
const JUMP_VELOCITY = -400.0

var target_pos: Vector2
var has_target = false

func _on_player_position(pos: Vector2):
	target_pos = pos
	has_target = true

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if has_target:
		var difference_x = target_pos.x - global_position.x
		if absf(difference_x) > 1.0:
			var direction := signf(difference_x)
			velocity.x = direction * SPEED
		else:
				velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
