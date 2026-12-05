extends Node3D
class_name MapSpace

@export var space_tile_prefab: PackedScene
@export var tile_unit_size: float

var map_size: Vector2i
var map_unit_size: Vector2i

func refill(new_size: Vector2i) -> void:
	map_size = new_size
	map_unit_size = new_size * tile_unit_size
	
	for tile in get_children():
		tile.free()
		
	for i in range(new_size.x*new_size.y):
		add_child(space_tile_prefab.instantiate())
		
	for ys in range(map_size.y):
		for xs in range(map_size.x):
			var current_tile = get_tile_space(Vector2i(xs,ys))
			
			current_tile.library = $"../Library"
			
			current_tile.position.x = tile_unit_size * xs
			current_tile.position.z = tile_unit_size * ys
			
			if xs > 0 && ys > 0:
				current_tile.neighbours[0] = get_tile_space(Vector2i(xs-1,ys-1))
			if ys > 0:
				current_tile.neighbours[1] = get_tile_space(Vector2i(xs,ys-1))
			if xs < map_size.x-1 && ys > 0:
				current_tile.neighbours[2] = get_tile_space(Vector2i(xs+1,ys-1))
			if xs < map_size.x-1:
				current_tile.neighbours[3] = get_tile_space(Vector2i(xs+1,ys))
			if xs < map_size.x-1 && ys < map_size.y-1:
				current_tile.neighbours[4] = get_tile_space(Vector2i(xs+1,ys+1))
			if ys < map_size.y-1:
				current_tile.neighbours[5] = get_tile_space(Vector2i(xs,ys+1))
			if xs > 0 && ys < map_size.y-1:
				current_tile.neighbours[6] = get_tile_space(Vector2i(xs-1,ys+1))
			if xs > 0:
				current_tile.neighbours[7] = get_tile_space(Vector2i(xs-1,ys))
				

func get_tile_space(tile_position: Vector2i) -> TileSpace:
	if tile_position.x < 0 || tile_position.x > map_size.x: return null
	if tile_position.y < 0 || tile_position.y > map_size.y: return null
	return get_child(tile_position.x % map_size.x + (map_size.x * tile_position.y))

func get_tile_position(tile_ui: MapTileUI) -> Vector2i:
	@warning_ignore("integer_division")
	return Vector2i(tile_ui.get_index() % map_size.x, tile_ui.get_index() / map_size.x)

#func get_height(tile_space: TileSpace) -> int:
	#return tile_space.position.y / tile_unit_size

func check_horizontal_stair_direction(stair: TileSpace) -> TileSpace.StairUpDirection:
	for neighbour in stair.neighbours:
		if neighbour == null: continue
		if not neighbour.neighbour_tag.has(TileResource.TileNeighbourTag.STAIRS_HORIZONTAL): continue
		if neighbour.stair_direction != TileSpace.StairUpDirection.NOT_SET:
			return neighbour.stair_direction
	return TileSpace.StairUpDirection.EAST if randi_range(0,1) == 0 else TileSpace.StairUpDirection.WEST
	
func adjust_tile_levels(tile: TileSpace, marked: Array[TileSpace]):
	if marked.has(tile): return
	marked.append(tile)
	var index: int = -1
	for neighbour in tile.neighbours:
		index += 1
		if neighbour == null: continue
		if neighbour.neighbour_tag.is_empty(): continue
		if neighbour.neighbour_tag.has(TileResource.TileNeighbourTag.STAIRS_HORIZONTAL):
			var direction: TileSpace.StairUpDirection = check_horizontal_stair_direction(neighbour)
			neighbour.stair_direction = direction
			if index == 3:
				if direction == TileSpace.StairUpDirection.EAST:
					if tile.neighbour_tag.has(TileResource.TileNeighbourTag.STAIRS_HORIZONTAL):
						neighbour.position.y = tile.position.y + tile_unit_size
					else:
						neighbour.position.y = tile.position.y
				elif direction == TileSpace.StairUpDirection.WEST:
					var child = neighbour.get_child(1)
					child.scale.z = -1
					neighbour.position.y = tile.position.y - tile_unit_size
			elif index == 5 || index == 1 and not marked.has(neighbour):
				neighbour.position.y = tile.position.y
		elif tile.neighbour_tag.has(TileResource.TileNeighbourTag.STAIRS_HORIZONTAL):
			if index == 3 || index == 1:
				if tile.stair_direction == TileSpace.StairUpDirection.EAST:
					neighbour.position.y = tile.position.y + tile_unit_size
				elif tile.stair_direction == TileSpace.StairUpDirection.WEST:
					if neighbour.neighbour_tag.has(TileResource.TileNeighbourTag.STAIRS_HORIZONTAL):
						neighbour.position.y = tile.position.y - tile_unit_size
					else:
						neighbour.position.y = tile.position.y
			elif index == 5 || index == 1 and not marked.has(neighbour):
				neighbour.position.y = tile.position.y
		else:
			neighbour.position.y = tile.position.y
		adjust_tile_levels(neighbour, marked)

func adjust_levels():
	var first_non_empty: TileSpace
	for tile: TileSpace in get_children():
		if tile.neighbour_tag.is_empty(): continue
		first_non_empty = tile
		break
		
	var marked: Array[TileSpace] = []
	
	adjust_tile_levels(first_non_empty, marked)
