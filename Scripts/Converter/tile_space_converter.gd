extends Node

@onready var library: TileSpaceTagLibrary

func unpack(tile_resource: TileResource, tile_space: TileSpace) -> void:
	tile_space.neighbour_tag = tile_resource.neighbour_tag
	tile_space.update_neighbours()
	
