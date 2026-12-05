extends CharacterBody3D
class_name Player

static var instance: Player

@onready var camera: Camera3D = $"Camera3D"
@onready var raycast: RayCast3D = $"Camera3D/RayCast3D"

@onready var initial_camera_position: Vector3 = camera.position

@export var bass: AudioStreamPlayer
@export var arp: AudioStreamPlayer
@export var chords: AudioStreamPlayer
@export var melody: AudioStreamPlayer
@export var drums: AudioStreamPlayer
@export var feeler: Area3D

var action_level: float = 0.0
var tolyan_level: float = 0.0

var speed = 6.0

var movement_allowed: bool = true

func _ready() -> void:
	instance = self

func _input(event: InputEvent) -> void:
	if stunn_timer > 0: return
	if not movement_allowed: return
	if event is InputEventMouseMotion:
		rotation.y -= event.relative.x * 0.005
		camera.rotation.x -= event.relative.y * 0.005
		camera.rotation.x = clamp(camera.rotation.x, -0.5*PI, 0.5*PI)
		Input.warp_mouse(get_window().size*0.5)
	elif event is InputEventKey:
		if event.keycode == KEY_E and event.is_pressed() and raycast.active_object is Interactible:
			raycast.active_object.interact()
		if event.keycode == KEY_2 and event.is_pressed():
			take_damage(2)
		if event.keycode == KEY_3 and event.is_pressed():
			take_damage(3)
		if event.keycode == KEY_4 and event.is_pressed():
			take_damage(4)

var is_stunned: bool = false
var stunn_timer: float = 0.0
func take_damage(stunn_time: float, source_global_position: Vector3 = Vector3.FORWARD) -> void:
	stunn_timer += stunn_time
	is_stunned = true
	
	create_tween().tween_property(camera, "position", Vector3(0.0, -0.8, 0.0), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)
	create_tween().tween_property(camera, "rotation", Vector3(-PI*0.5, camera.rotation.y, camera.rotation.z), 0.2).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_CIRC)
	
	DungeonUI.instance.take_damage(stunn_time)
	
func stand_up() -> void:
	is_stunned = false
	create_tween().tween_property(camera, "rotation", Vector3(0.0, camera.rotation.y, camera.rotation.z), 0.5).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
	await create_tween().tween_property(camera, "position", initial_camera_position, 0.5).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD).finished
	stunn_timer = 0.0

var walk_phase: float = 0.0
func _physics_process(delta: float) -> void:
	action_level = lerp(action_level, feeler.exist, 0.05)
	tolyan_level = lerp(tolyan_level, feeler.tolyan, 0.05)
	
	if drums != null:
		drums.volume_linear = action_level
		arp.volume_linear = action_level
		chords.volume_linear = action_level
		bass.volume_linear = 1.0-tolyan_level
		melody.volume_linear = 1.0-tolyan_level
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if not movement_allowed:
		move_and_slide()
		return
		
	if is_on_floor() and Input.is_action_just_pressed("lift"):
		velocity.y = 5
		
	if stunn_timer > 0.5:
		velocity.x = 0
		velocity.z = 0
		stunn_timer -= delta
	elif stunn_timer <= 0.5 and is_stunned:
		stand_up()
		stunn_timer -= delta
	else:
		if Input.is_action_pressed("shift"):
			speed = 3.0
		else:
			speed = 6.0
	
		if velocity.length_squared() >= 0.01:
			walk_phase += delta * speed / 6
			
		camera.position.y = initial_camera_position.y + sin(walk_phase*13 )*0.07
		camera.rotation.z = sin(walk_phase*6.5+0.1)*0.02
	
		var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if direction:
			velocity.x = direction.x * speed
			velocity.z = direction.z * speed
		else:
			velocity.x = move_toward(velocity.x, 0, speed)
			velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()
