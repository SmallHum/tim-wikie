extends PanelContainer
class_name DungeonUI

@onready var tileset: BoxContainer = $"VBoxContainer/HBoxContainer/Tileset/Container"
@onready var map: MapUI = $"VBoxContainer/HBoxContainer/MapContainer/Map"

@export var selected_tile: TileResource
@export var eraser_tile: TileResource

@export var hint_label: Label

static var instance: DungeonUI

var left_held: bool = false
var middle_held: bool = false
var right_held: bool = false

var is_open: bool = false

@onready var open_position: Vector2 = position
@onready var close_position: Vector2 = position + Vector2(0, 1000)
@onready var dungeon_converter: Node2D = $"DungeonConverter"

func _ready() -> void:
	close()
	position = close_position
	instance = self
	
func _unhandled_input(event: InputEvent) -> void:
	# Re-capture if the user clicks inside the window while uncaptured
	if event is InputEventMouseButton and event.pressed:
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED and Player.instance.movement_allowed:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_IN and Player.instance.movement_allowed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif what == NOTIFICATION_APPLICATION_FOCUS_OUT and not Player.instance.movement_allowed:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
func open() -> void:
	hint_label.visible = true
	Player.instance.movement_allowed = false
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	position = close_position
	create_tween().tween_property(self, "position", open_position, 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CIRC)
	
func close() -> void:
	hint_label.visible = false
	Player.instance.movement_allowed = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	position = open_position
	create_tween().tween_property(self, "position", close_position, 0.2).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_CIRC)

func take_damage(stunn_time: float) -> void:
	map.take_damage(stunn_time)

func _input(event: InputEvent) -> void:
	
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE and event.is_pressed():
			if is_open:
				if not Player.instance.movement_allowed:
					is_open = false
					close()
			else:
				if Player.instance.movement_allowed:
					is_open = true
					open()
	
	if event is InputEventMouseButton:
		if event.is_pressed():
			if event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
				left_held = true
			elif event.button_index == MouseButton.MOUSE_BUTTON_MIDDLE:
				middle_held = true
				map.last_scroll_position = Vector2i(map.scroll_horizontal, map.scroll_vertical)
				map.last_scroll_mouse_position = event.global_position - map.global_position
			elif event.button_index == MouseButton.MOUSE_BUTTON_RIGHT:
				right_held = true
		if event.is_released():
			if event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
				left_held = false
			elif event.button_index == MouseButton.MOUSE_BUTTON_MIDDLE:
				middle_held = false
			elif event.button_index == MouseButton.MOUSE_BUTTON_RIGHT:
				right_held = false
