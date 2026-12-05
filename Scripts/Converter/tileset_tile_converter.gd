extends Node

func unpack(tile_resource: TileResource, tileset_tile_ui: TilesetTileUI) -> void:
	tileset_tile_ui.neighbour_tag = tile_resource.neighbour_tag
	tileset_tile_ui.texture_rect.texture = tile_resource.icon_texture
	tileset_tile_ui.texture = tile_resource.texture
	tileset_tile_ui.joined_sides_atlas = tile_resource.joined_sides_atlas
	tileset_tile_ui.erasable = tile_resource.erasable
	
func pack(tileset_tile_ui: TilesetTileUI) -> TileResource:
	var result: TileResource = TileResource.new()
	result.neighbour_tag = tileset_tile_ui.neighbour_tag
	result.texture = tileset_tile_ui.texture
	result.icon_texture = tileset_tile_ui.texture_rect.texture
	result.joined_sides_atlas = tileset_tile_ui.joined_sides_atlas
	result.erasable = tileset_tile_ui.erasable
	return result
