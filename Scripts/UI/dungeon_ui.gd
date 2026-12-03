extends PanelContainer
class_name DungeonUI

@onready var tileset: BoxContainer = $"VBoxContainer/HBoxContainer/Tileset/Container"
@onready var map: MapUI = $"VBoxContainer/HBoxContainer/MapContainer/Map"

@export var selected_tile: TileResource
@export var eraser_tile: TileResource

var left_held: bool = false
var middle_held: bool = false
var right_held: bool = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed():
			if event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
				left_held = true
			elif event.button_index == MouseButton.MOUSE_BUTTON_MIDDLE:
				middle_held = true
				map.last_scroll_position = Vector2i(map.scroll_horizontal, map.scroll_vertical)
				map.last_scroll_mouse_position = event.global_position - map.global_position
				print(map.last_scroll_mouse_position)
			elif event.button_index == MouseButton.MOUSE_BUTTON_RIGHT:
				right_held = true
		if event.is_released():
			if event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
				left_held = false
			elif event.button_index == MouseButton.MOUSE_BUTTON_MIDDLE:
				middle_held = false
			elif event.button_index == MouseButton.MOUSE_BUTTON_RIGHT:
				right_held = false
