extends RayCast3D

var previous_object: Node
var active_object: Node

func _process(_delta: float) -> void:
	previous_object = active_object
	active_object = get_collider()
	if is_instance_valid(previous_object):
		if previous_object != active_object and previous_object is Interactible:
				previous_object.message.visible = false
	if active_object == null: return
	if active_object is Interactible:
			active_object.message.visible = true
		
