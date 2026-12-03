extends Resource
class_name TileResource

enum TileNeighbourTag{
	ROCK,
	INSIDE_SPACE,
	BRICK_WALL,
	STAIRS,
	}

@export var neighbour_tag: Array[TileNeighbourTag]

@export var texture: Texture2D
@export var icon_texture: Texture2D
@export var joined_sides_atlas: Texture2D

@export var tile_space: PackedScene
