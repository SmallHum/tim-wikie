extends Node

@onready var tileset_ui: TilesetUI = $".."
@onready var tileset_tile_converter: Node = $"../TilesetTileConverter"

func unpack(tileset: Array[TileResource]):
	tileset_ui.refill(tileset.size())
	
	var index: int = 0
	for tile_resource: TileResource in tileset:
		tileset_tile_converter.unpack(tile_resource, tileset_ui.list.get_child(index))
		index += 1

func pack() -> Array[TileResource]:
	var result: Array[TileResource] = []
	
	for tileset_tile_ui: TilesetTileUI in tileset_ui.list.get_children():
		result.append(tileset_tile_converter.pack(tileset_tile_ui))
	
	return result
