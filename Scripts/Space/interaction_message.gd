extends Label3D
class_name InteractionMessage

@onready var camera: Camera3D = get_viewport().get_camera_3d()

#func _process(delta: float) -> void:
	#var rel = global_position - camera.global_position
	#rotation.y = atan2(-rel.z, rel.x)
