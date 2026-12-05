extends MeshInstance3D

@onready var camera = get_viewport().get_camera_3d()

@export var up: Texture2D
@export var up_left: Texture2D
@export var left: Texture2D
@export var down_left: Texture2D
@export var down: Texture2D
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var rel: Vector3 = camera.global_position - global_position
	var cam_angle = fmod(atan2(-rel.z, rel.x) - global_rotation.y + (PI*0.125) - (PI*0.5), 2*PI)
	var index: int = (cam_angle + PI) * 4.0 / PI
	var material = (get_surface_override_material(0) as StandardMaterial3D)
	match index:
		0:
			material.albedo_texture = left
			material.uv1_scale.x = -1
		1:
			material.albedo_texture = down_left
			material.uv1_scale.x = -1
		2:
			material.albedo_texture = down
			material.uv1_scale.x = 1
		3:
			material.albedo_texture = down_left
			material.uv1_scale.x = 1
		4:
			material.albedo_texture = left
			material.uv1_scale.x = 1
		5:
			material.albedo_texture = up_left
			material.uv1_scale.x = 1
		6:
			material.albedo_texture = up
			material.uv1_scale.x = 1
		7:
			material.albedo_texture = up_left
			material.uv1_scale.x = -1
	
