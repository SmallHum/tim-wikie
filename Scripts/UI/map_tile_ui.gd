extends PanelContainer
class_name MapTileUI

@export var neighbour_tag: Array[TileResource.TileNeighbourTag]
@onready var texture_rect: TextureRect = $"TextureRect"
@export var icon_texture: Texture2D
@export var joined_sides_atlas: Texture2D
@export var erasable: bool = true

@export var neighbours: Array[MapTileUI] = [null, null, null, null, 
											null, null, null, null]

#VIBECODED LMAO
const BLOB_LOOKUP = [
	0,  0,  1,  1,  0,  0,  1,  1,  2,  2,  3,  3,  2,  2,  4,  4,
	 0,  0,  1,  1,  0,  0,  1,  1,  2,  2,  3,  3,  2,  2,  4,  4,
	 5,  5,  6,  6,  5,  5,  6,  6,  7,  7,  8,  8,  7,  7,  9,  9,
	 5,  5,  6,  6,  5,  5,  6,  6, 10, 10, 11, 11, 10, 10, 12, 12,
	 0,  0,  1,  1,  0,  0,  1,  1,  2,  2,  3,  3,  2,  2,  4,  4,
	 0,  0,  1,  1,  0,  0,  1,  1,  2,  2,  3,  3,  2,  2,  4,  4,
	 5,  5,  6,  6,  5,  5,  6,  6,  7,  7,  8,  8,  7,  7,  9,  9,
	 5,  5,  6,  6,  5,  5,  6,  6, 10, 10, 11, 11, 10, 10, 12, 12,
	13, 13, 14, 15, 13, 13, 14, 15, 16, 16, 17, 18, 16, 16, 19, 20,
	13, 13, 14, 15, 13, 13, 14, 15, 16, 16, 17, 18, 16, 16, 19, 20,
	21, 21, 22, 23, 21, 21, 22, 23, 24, 24, 25, 26, 24, 24, 27, 28,
	21, 21, 22, 23, 21, 21, 22, 23, 29, 29, 30, 31, 29, 29, 32, 33,
	13, 13, 14, 15, 13, 13, 14, 15, 16, 16, 17, 18, 16, 16, 19, 20,
	13, 13, 14, 15, 13, 13, 14, 15, 16, 16, 17, 18, 16, 16, 19, 20,
	34, 34, 35, 36, 34, 34, 35, 36, 37, 37, 38, 39, 37, 37, 40, 41,
	34, 34, 35, 36, 34, 34, 35, 36, 42, 42, 43, 44, 42, 42, 45, 46
]

var neighbour_mask: int = 0
var draw_locked: bool = false

func set_fade(value: float) -> void:
	texture_rect.set_instance_shader_parameter("phase", value)
	
func draw_animation() -> void:
	await create_tween().tween_method(set_fade, 0.0, 1.0, 0.1).finished
	
func erase_animation() -> void:
	texture_rect.set_instance_shader_parameter("grow_viewport_position", get_viewport().get_mouse_position())
	await create_tween().tween_method(set_fade, 1.0, 0.0, 0.1).finished

func draw_tile(tile_resource: TileResource, map_tile_converter: Node) -> void:
	#if not erasable: return
	if tile_resource == null:
		return
	if tile_resource.neighbour_tag == neighbour_tag:
		return
	draw_locked = true
	#await erase_animation()
	map_tile_converter.unpack(tile_resource, self)
	update_neighbours()
	#await draw_animation()
	draw_locked = false
	
func texture_from_atlas(mask: int) -> Texture2D:
	var index: int = BLOB_LOOKUP[mask]
	@warning_ignore("integer_division")
	var width: int = joined_sides_atlas.get_width()/64
	@warning_ignore("integer_division")
	var new_image: Image = joined_sides_atlas.get_image().get_region(Rect2i(64*(index%width), 64*(index/width), 64, 64))
	return ImageTexture.create_from_image(new_image)
	
func update_join_texture() -> void:
	if joined_sides_atlas == null: return
	texture_rect.texture = texture_from_atlas(neighbour_mask)
	
func shares_tags(other_tile: MapTileUI) -> bool:
	for tag: TileResource.TileNeighbourTag in other_tile.neighbour_tag:
		if neighbour_tag.has(tag):
			return true
	return false
	
func update_neighbours() -> void:
	var bit: int = 1
	var side: int = -1
	for neighbour in neighbours:
		side += 1
		if neighbour == null:
			neighbour_mask = neighbour_mask & ~(bit << side)
			update_join_texture()
		elif not shares_tags(neighbour):
			neighbour_mask = neighbour_mask & ~(bit << side)
			neighbour.neighbour_mask = neighbour.neighbour_mask & ~(bit << ((4+side)%8))
			neighbour.update_join_texture()
		else:
			neighbour_mask = neighbour_mask | (bit << side)
			neighbour.neighbour_mask = neighbour.neighbour_mask | (bit << ((4+side)%8))
			neighbour.update_join_texture()
	#texture_rect.texture = joined_sides_atlas[BLOB_LOOKUP[mask]]
	update_join_texture()
