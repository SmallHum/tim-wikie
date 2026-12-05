extends Node

@onready var tile_space_converter: Node = $"../TileSpaceConverter"
@onready var map_space: MapSpace = $"../MapSpace"

func unpack(map_resource: MapResource) -> void:
	map_space.refill(map_resource.size)
	
	for tile_position: Vector2i in map_resource.tiles:
		var tile_space: TileSpace = map_space.get_tile_space(tile_position)
		if tile_space == null: continue
		tile_space_converter.unpack(map_resource.tiles[tile_position],tile_space)

	await get_tree().process_frame

	map_space.adjust_levels()
