extends ScrollContainer
class_name MapUI

@export var map_tile_prefab: PackedScene

@export var dirty_tile: TileResource

var first_non_empty: MapTileUI

@onready var dungeon_ui: DungeonUI = $"../../../.."
@onready var grid: GridContainer = $"GridContainer"
@onready var map_tile_converter: Node = $"MapTileConverter"
#@onready var background: TextureRect = $"Background"

@onready var zoom_slider: HSlider = $"../../../HBoxContainer2/HSlider"

var map_size: Vector2i
var map_pixel_size: Vector2i

var last_scroll_position: Vector2i
var last_scroll_mouse_position: Vector2i
var mouse_map_position: Vector2i
var scale_factor: float = 1.0
var lerped_scale_factor: float = 1.0

func _ready() -> void:
	zoom_slider.value_changed.connect(on_zoom_slide_value_changed)

func bind_tiles() -> void:
	for ys in range(map_size.y):
		for xs in range(map_size.x):
			var current_tile = get_tile_ui(Vector2i(xs,ys))
			if xs > 0 && ys > 0:
				current_tile.neighbours[0] = get_tile_ui(Vector2i(xs-1,ys-1))
			if ys > 0:
				current_tile.neighbours[1] = get_tile_ui(Vector2i(xs,ys-1))
			if xs < map_size.x-1 && ys > 0:
				current_tile.neighbours[2] = get_tile_ui(Vector2i(xs+1,ys-1))
			if xs < map_size.x-1:
				current_tile.neighbours[3] = get_tile_ui(Vector2i(xs+1,ys))
			if xs < map_size.x-1 && ys < map_size.y-1:
				current_tile.neighbours[4] = get_tile_ui(Vector2i(xs+1,ys+1))
			if ys < map_size.y-1:
				current_tile.neighbours[5] = get_tile_ui(Vector2i(xs,ys+1))
			if xs > 0 && ys < map_size.y-1:
				current_tile.neighbours[6] = get_tile_ui(Vector2i(xs-1,ys+1))
			if xs > 0:
				current_tile.neighbours[7] = get_tile_ui(Vector2i(xs-1,ys))

func refill(new_size: Vector2i) -> void:
	map_size = new_size
	map_pixel_size = new_size * 64.0
	
	grid.columns = new_size.x
	
	#background.custom_minimum_size = map_pixel_size * lerped_scale_factor
	#background.custom_maximum_size = background.custom_minimum_size
	
	for tile in grid.get_children():
		tile.free()
		
	for i in range(new_size.x*new_size.y):
		grid.add_child(map_tile_prefab.instantiate())
		
	await get_tree().process_frame
	
	scroll_horizontal = map_pixel_size.x/2
	scroll_vertical = map_pixel_size.y/2
	
func take_damage(stunn_time: float) -> void:
	var karakulya_count: int = (stunn_time + randf()) * 5
	
	var cursor: Vector2i = get_tile_position(first_non_empty)
	for i in range(karakulya_count):
		var at_cursor: MapTileUI = get_tile_ui(cursor)
		if not at_cursor.neighbour_tag.has(TileResource.TileNeighbourTag.ENTRANCE):
			at_cursor.draw_tile(dirty_tile, map_tile_converter)
		var new_random: Vector2i
		while true:
			new_random = Vector2i(randi_range(-3,3), randi_range(-3,3))
			var at_new_cursor: MapTileUI = get_tile_ui(cursor+new_random)
			if at_new_cursor == null: continue
			if at_new_cursor.neighbour_tag.has(TileResource.TileNeighbourTag.ENTRANCE): continue
			break
		cursor += new_random

func get_tile_ui(tile_position: Vector2i) -> MapTileUI:
	if tile_position.x < 0 || tile_position.x > map_size.x: return null
	if tile_position.y < 0 || tile_position.y > map_size.y: return null
	return grid.get_child(tile_position.x % grid.columns + (grid.columns * tile_position.y))

func get_tile_position(tile_ui: MapTileUI) -> Vector2i:
	@warning_ignore("integer_division")
	return Vector2i(tile_ui.get_index() % grid.columns, tile_ui.get_index() / grid.columns)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouse:
		mouse_map_position = event.position
		
		var scroll_distance: Vector2i = -event.position
		
		if dungeon_ui.middle_held:
			scroll_horizontal = (scroll_distance.x\
			 + last_scroll_mouse_position.x) / scale_factor\
			+ last_scroll_position.x
			scroll_vertical = (scroll_distance.y\
			 + last_scroll_mouse_position.y) / scale_factor\
			+ last_scroll_position.y
			
		var hovered_control: Control = get_viewport().gui_get_hovered_control()
		if hovered_control is MapTileUI:
			if not hovered_control.erasable: return
			if dungeon_ui.left_held and not hovered_control.draw_locked:
				hovered_control.draw_tile(dungeon_ui.selected_tile, map_tile_converter)
			if dungeon_ui.right_held and not hovered_control.draw_locked:
				hovered_control.draw_tile(dungeon_ui.eraser_tile, map_tile_converter)

func on_zoom_slide_value_changed(new_value: float) -> void:
	var new_scale_factor: float = exp((new_value - 1.0) * 0.4)
	scale_factor = new_scale_factor
	
	#background.custom_minimum_size = map_pixel_size * scale_factor
	#background.custom_maximum_size = background.custom_minimum_size

func _process(_delta: float) -> void:
	
	lerped_scale_factor = lerp(lerped_scale_factor, scale_factor, 0.1)
	
	grid.pivot_offset.x = scroll_horizontal + (size.x*0.5)
	grid.pivot_offset.y = scroll_vertical + (size.y*0.5)
	
	#background.pivot_offset = grid.pivot_offset
	
	grid.scale.x = lerped_scale_factor
	grid.scale.y = grid.scale.x
	
