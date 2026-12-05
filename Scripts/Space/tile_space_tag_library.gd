extends Node3D
class_name TileSpaceTagLibrary

@export var tile_model_getters: Dictionary[TileResource.TileNeighbourTag, TileModelGetter]

func update_tile_model(tile_space: TileSpace) -> void:
	for node in tile_space.get_children():
		node.queue_free()
	for tag in tile_space.neighbour_tag:
		if not tile_model_getters.has(tag): continue
		var node = tile_model_getters[tag].get_model(tile_space).duplicate()
		node.visible = true
		tile_space.add_child(node)
