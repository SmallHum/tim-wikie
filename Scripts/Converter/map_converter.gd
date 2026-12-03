extends Node

@onready var map_ui: MapUI = $".."
@onready var map_tile_converter: Node = $"../MapTileConverter"

func unpack(map_resource: MapResource):
	map_ui.refill(map_resource.size)
	
	for tile_position: Vector2i in map_resource.tiles:
		map_tile_converter.unpack(map_resource.tiles[tile_position],map_ui.get_tile_ui(tile_position))

func pack() -> MapResource:
	var result: MapResource = MapResource.new()
	
	var size: Vector2i
	size.x = map_ui.grid.columns
	@warning_ignore("integer_division")
	size.y = map_ui.grid.get_child_count()/size.x
	result.size = size
	
	for tile: MapTileUI in map_ui.grid.get_children():
		var tile_position: Vector2i = map_ui.get_tile_position(tile)
		result.tiles.get_or_add(tile_position, map_tile_converter.pack(tile))
	
	return result
