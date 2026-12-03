extends ScrollContainer
class_name TilesetUI

@export var tileset_tile_prefab: PackedScene
@export var tileset_joined_tile_prefab: PackedScene

@onready var dungeon_ui: DungeonUI = $"../../.."
@onready var list: Container = $"Container"
@onready var tileset_tile_converter: Node = $"TilesetTileConverter"

func refill(new_size: int) -> void:
	for tile in list.get_children():
		tile.queue_free()
	for i in range(new_size):
		var tileset_tile_ui: TilesetTileUI = tileset_tile_prefab.instantiate()
		list.add_child(tileset_tile_ui)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var hovered_control: Control = get_viewport().gui_get_hovered_control()
		if hovered_control is TilesetTileUI:
			if event.is_pressed() and event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
				dungeon_ui.selected_tile = tileset_tile_converter.pack(hovered_control)
