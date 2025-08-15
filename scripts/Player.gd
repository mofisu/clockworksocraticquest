extends CharacterBody2D

# ---- Tunables ----
const MAX_SPEED := 150.0
const ACCEL := 900.0
const FRICTION := 1200.0

const GRAVITY := 1000.0
const JUMP_VELOCITY := -320.0
const JUMP_CUT := 0.5        # how much we cut upward speed on early release (0..1)

const COYOTE_TIME := 0.12    # seconds after leaving ground you can still jump
const JUMP_BUFFER := 0.12    # press jump a bit early and store it

# ---- Internals ----
var _coyote_timer := 0.0
var _buffer_timer := 0.0

func _physics_process(delta: float) -> void:
	# Input
	var input_x := Input.get_axis("ui_left", "ui_right")

	# Horizontal accel/decel
	if input_x != 0:
		velocity.x = move_toward(velocity.x, input_x * MAX_SPEED, ACCEL * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, FRICTION * delta)

	# Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Timers
	if is_on_floor():
		_coyote_timer = COYOTE_TIME
	else:
		_coyote_timer = max(_coyote_timer - delta, 0.0)

	if Input.is_action_just_pressed("ui_accept"):
		_buffer_timer = JUMP_BUFFER
	else:
		_buffer_timer = max(_buffer_timer - delta, 0.0)

	# Jump if buffered and we have ground/coyote
	if _buffer_timer > 0.0 and (_coyote_timer > 0.0 or is_on_floor()):
		velocity.y = JUMP_VELOCITY
		_buffer_timer = 0.0
		_coyote_timer = 0.0

	# Variable jump height
	if Input.is_action_just_released("ui_accept") and velocity.y < 0.0:
		velocity.y *= JUMP_CUT

	move_and_slide()
