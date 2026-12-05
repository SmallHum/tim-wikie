extends Resource
class_name TileResource

enum TileNeighbourTag{
	ROCK,
	INSIDE_SPACE,
	BRICK_WALL,
	STAIRS,
	STAIRS_VERTICAL,
	STAIRS_HORIZONTAL,
	ENTRANCE,
	KARAKULYA
	}

@export var neighbour_tag: Array[TileNeighbourTag]

@export var texture: Texture2D
@export var icon_texture: Texture2D
@export var joined_sides_atlas: Texture2D
@export var erasable: bool = true

#казан
#зелье
#пиво
#сумка
#телега 
#шляпа

#код инкубатора: пусть сгинет всякий познавший смысл сия послания
