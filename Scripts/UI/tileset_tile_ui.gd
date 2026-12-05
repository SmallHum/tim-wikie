extends PanelContainer
class_name TilesetTileUI

@export var neighbour_tag: Array[TileResource.TileNeighbourTag]
@export var texture: Texture2D
@onready var texture_rect: TextureRect = $"TextureRect"
@export var joined_sides_atlas: Texture2D
@export var erasable: bool
