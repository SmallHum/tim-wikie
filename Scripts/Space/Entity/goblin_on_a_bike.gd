extends CharacterBody3D
class_name GoblinOnABike

@onready var standing_sprite: MeshInstance3D = $"Standing"
@onready var riding_sprite: MeshInstance3D = $"Riding"
@onready var activation_music: AudioStreamPlayer3D = $"AudioStreamPlayer3D"
@onready var explosion: AudioStreamPlayer3D = $"Explosion"
@export var explosion_scene: PackedScene

var activated: bool = false
var activation_time: float = 0.0

var riding_dir: Vector2 = Vector2.ZERO
var riding_accel: float = 0

var is_stunned: bool = false
var riding_stunn: float = 0

func look_at_player() -> void:
	var rel = get_viewport().get_camera_3d().global_position - global_position
	riding_dir = Vector2(rel.x, rel.z).normalized()
	rotation.y = atan2(-riding_dir.y, riding_dir.x)

func activate() -> void:
	standing_sprite.visible = false
	riding_sprite.visible = true
	activation_music.play()
	activated = true
	look_at_player()

func explode() -> void:
	standing_sprite.visible = true
	riding_sprite.visible = false
	explosion.play()
	var node = explosion_scene.instantiate()
	add_sibling(node)
	node.global_position = global_position
	look_at_player()

var riding_time = 0.0
func _physics_process(delta: float) -> void:
	if riding_stunn > 0:
		riding_stunn -= delta
		return
	elif is_stunned:
		is_stunned = false
		activate()
	
	if activation_time > 0:
		activation_time -= delta
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if activated:
		riding_time += delta
		riding_sprite.scale.y = 1.0 + sin(riding_time * 5.5 * riding_accel) * 0.2
		riding_sprite.scale.x = 1.0 + cos(riding_time * 5.5 * riding_accel) * 0.2
		
		velocity.x = riding_dir.x * riding_accel
		velocity.z = riding_dir.y * riding_accel
		
		riding_accel += delta * 16
		
		if is_on_wall() and velocity.length_squared() >= 10:
			if get_last_slide_collision().get_normal().dot(Vector3(riding_dir.x, 0.0, riding_dir.y)) <= -0.8:
				riding_accel = 0.0
				riding_stunn = 4.0
				is_stunned = true
				explode()
			elif get_slide_collision_count() > 2:
				riding_accel = 0.0
				riding_stunn = 4.0
				is_stunned = true
				explode()

	move_and_slide()
