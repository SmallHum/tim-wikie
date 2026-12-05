extends Node

func unpack(tile_resource: TileResource, map_tile_ui: MapTileUI) -> void:
	map_tile_ui.neighbour_tag = tile_resource.neighbour_tag
	map_tile_ui.texture_rect.texture = tile_resource.texture
	map_tile_ui.icon_texture = tile_resource.icon_texture
	map_tile_ui.joined_sides_atlas = tile_resource.joined_sides_atlas
	map_tile_ui.erasable = tile_resource.erasable
	if map_tile_ui.neighbour_tag.is_empty():
		map_tile_ui.erasable = true
	
func pack(map_tile_ui: MapTileUI) -> TileResource:
	var result: TileResource = TileResource.new()
	result.neighbour_tag = map_tile_ui.neighbour_tag
	result.texture = map_tile_ui.texture_rect.texture
	result.icon_texture = map_tile_ui.icon_texture
	result.joined_sides_atlas = map_tile_ui.joined_sides_atlas
	result.erasable = map_tile_ui.erasable
	return result
