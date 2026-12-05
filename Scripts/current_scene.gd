extends CanvasLayer
class_name CurrentScene

static var instance: CurrentScene

var player_dungeon_resource: DungeonResource
var etalon_dungeon_resource: DungeonResource

@onready var color_rect: ColorRect = $"../ZATEMNENIYE/ColorRect"
@onready var fourthree_1: ColorRect = $"../ZATEMNENIYE/ColorRect2"
@onready var fourthree_2: ColorRect = $"../ZATEMNENIYE/ColorRect3"

var result_percent: float = 0.0
var helped_tolyan: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	instance = self
	widescreen()
	
func widescreen() -> void:
	fourthree_1.visible = false
	fourthree_2.visible = false
	
func fourbythree() -> void:
	fourthree_1.visible = true
	fourthree_2.visible = true
	
func arrays_equal(a: Array, b: Array) -> bool:
	if a.size != b.size: return false
	for i in range(a.size()):
		if a[i] != b[i]: return false
	return true
	
func compare_dungeon_resources() -> float:
	var total: float = 0
	var correct: float = 0
	for ys in player_dungeon_resource.map.size.y:
		for xs in player_dungeon_resource.map.size.x:
			var position: Vector2i = Vector2i(xs, ys)
			var player_tile = player_dungeon_resource.map.tiles[position]
			var dungeon_tile = etalon_dungeon_resource.map.tiles[position]
			if dungeon_tile.neighbour_tag.is_empty(): continue
			total += 1
			if arrays_equal(dungeon_tile.neighbour_tag, player_tile.neighbour_tag):
				correct += 1
	result_percent = correct / total
	return correct / total

func switch_scene(new_scene: PackedScene) -> void:
	await create_tween().tween_property(color_rect, "color", Color.BLACK, 0.4).finished
	for c in get_children():
		c.free()
	await get_tree().create_timer(0.5).timeout
	add_child(new_scene.instantiate())
	await create_tween().tween_property(color_rect, "color", Color(0.0, 0.0, 0.0, 0.0), 0.4).finished
