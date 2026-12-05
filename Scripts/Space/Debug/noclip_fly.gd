extends CharacterBody3D


const SPEED = 15.0
const JUMP_VELOCITY = 4.5

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotation.y -= event.relative.x * 0.005
		rotation.x -= event.relative.y * 0.005
		rotation.x = clamp(rotation.x, -PI*0.5, PI*0.5)

func _physics_process(delta: float) -> void:
	# Handle jump.
	if Input.is_action_pressed("lift"):
		position.y += SPEED * delta
	elif Input.is_action_pressed("shift"):
		position.y += -SPEED * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
