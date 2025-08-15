extends CharacterBody2D

const SPEED := 140.0
const JUMP_VELOCITY := -300.0
const GRAVITY := 900.0

func _physics_process(delta: float) -> void:
	# Left/Right movement
	var x := Input.get_axis("ui_left", "ui_right")
	velocity.x = x * SPEED

	# Apply gravity if not on floor
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Jump if on floor
	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY

	move_and_slide()
