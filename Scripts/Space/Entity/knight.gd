extends CharacterBody3D
class_name Knight

@export var sprite: AnimatedSprite3D
@export var bullet_scene: PackedScene
@export var bullet_spawn_point: Node3D

@export var passive_smoke: GPUParticles3D
@export var active_smoke: GPUParticles3D

var activated: bool = false
func activate() -> void:
	activated = true
	passive_smoke.emitting = false
	sprite.play(&"throwing")
	await sprite.animation_finished
	active_smoke.emitting = true
	var bullet = bullet_scene.instantiate()
	add_sibling(bullet)
	var rel = get_viewport().get_camera_3d().global_position - global_position
	bullet.global_position = bullet_spawn_point.global_position + rel.normalized()
	rel = get_viewport().get_camera_3d().global_position - global_position
	bullet.shoot(Vector2(rel.x,rel.z).normalized())
	await get_tree().create_timer(0.9).timeout
	active_smoke.emitting = false
	sprite.play(&"idle")
	await get_tree().create_timer(1.7).timeout
	passive_smoke.emitting = true
	activated = false
	
func exhale(ammount: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	move_and_slide()
