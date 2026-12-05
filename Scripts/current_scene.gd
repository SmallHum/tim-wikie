extends CanvasLayer
class_name CurrentScene

static var instance: CurrentScene

var player_dungeon_resource: DungeonResource
var etalon_dungeon_resource: DungeonResource

@onready var color_rect: ColorRect = $"../ZATEMNENIYE/ColorRect"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	instance = self
	
func arrays_equal(a: Array, b: Array) -> bool:
	if a.size != b.size: return false
	for i in range(a.size()):
		if a[i] != b[i]: return false
	return true
	
func compare_dungeon_resources() -> int:
	var total: float = 0
	var correct: float = 0
	for ys in player_dungeon_resource.map.size.y:
		for xs in player_dungeon_resource.map.size.x:
			var position: Vector2i = Vector2i(xs, ys)
			var player_tile = player_dungeon_resource.map.tiles[position]
			var dungeon_tile = player_dungeon_resource.map.tiles[position]
			if dungeon_tile.neighbour_tag.is_empty(): continue
			total += 1
			if arrays_equal(dungeon_tile.neighbour_tag, player_tile.neighbour_tag):
				correct += 1
	return (correct+0.5) / total

func switch_scene(new_scene: PackedScene) -> void:
	await create_tween().tween_property(color_rect, "color", Color.BLACK, 0.4).finished
	for c in get_children():
		c.free()
	await get_tree().create_timer(0.5).timeout
	add_child(new_scene.instantiate())
	await create_tween().tween_property(color_rect, "color", Color(0.0, 0.0, 0.0, 0.0), 0.4).finished
