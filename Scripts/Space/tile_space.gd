extends Node3D
class_name TileSpace

@export var neighbour_tag: Array[TileResource.TileNeighbourTag]

var library: TileSpaceTagLibrary

@export var neighbours: Array[TileSpace] = [null, null, null, null, 
											null, null, null, null]

#VIBECODED LMAO
const BLOB_LOOKUP = [
	0,  0,  1,  1,  0,  0,  1,  1,  2,  2,  3,  3,  2,  2,  4,  4,
	 0,  0,  1,  1,  0,  0,  1,  1,  2,  2,  3,  3,  2,  2,  4,  4,
	 5,  5,  6,  6,  5,  5,  6,  6,  7,  7,  8,  8,  7,  7,  9,  9,
	 5,  5,  6,  6,  5,  5,  6,  6, 10, 10, 11, 11, 10, 10, 12, 12,
	 0,  0,  1,  1,  0,  0,  1,  1,  2,  2,  3,  3,  2,  2,  4,  4,
	 0,  0,  1,  1,  0,  0,  1,  1,  2,  2,  3,  3,  2,  2,  4,  4,
	 5,  5,  6,  6,  5,  5,  6,  6,  7,  7,  8,  8,  7,  7,  9,  9,
	 5,  5,  6,  6,  5,  5,  6,  6, 10, 10, 11, 11, 10, 10, 12, 12,
	13, 13, 14, 15, 13, 13, 14, 15, 16, 16, 17, 18, 16, 16, 19, 20,
	13, 13, 14, 15, 13, 13, 14, 15, 16, 16, 17, 18, 16, 16, 19, 20,
	21, 21, 22, 23, 21, 21, 22, 23, 24, 24, 25, 26, 24, 24, 27, 28,
	21, 21, 22, 23, 21, 21, 22, 23, 29, 29, 30, 31, 29, 29, 32, 33,
	13, 13, 14, 15, 13, 13, 14, 15, 16, 16, 17, 18, 16, 16, 19, 20,
	13, 13, 14, 15, 13, 13, 14, 15, 16, 16, 17, 18, 16, 16, 19, 20,
	34, 34, 35, 36, 34, 34, 35, 36, 37, 37, 38, 39, 37, 37, 40, 41,
	34, 34, 35, 36, 34, 34, 35, 36, 42, 42, 43, 44, 42, 42, 45, 46
]

enum StairUpDirection{
	NOT_SET,
	NORTH,
	EAST,
	SOUTH,
	WEST
}

var stair_direction: StairUpDirection = StairUpDirection.NOT_SET

var neighbour_mask: int = 0

func shares_tags(other_tile: TileSpace) -> bool:
	for tag: TileResource.TileNeighbourTag in other_tile.neighbour_tag:
		if neighbour_tag.has(tag):
			return true
	return false
	
func update_neighbours() -> void:
	var bit: int = 1
	var side: int = -1
	for neighbour in neighbours:
		side += 1
		if neighbour == null:
			neighbour_mask = neighbour_mask & ~(bit << side)
			library.update_tile_model(self)
		elif not shares_tags(neighbour):
			neighbour_mask = neighbour_mask & ~(bit << side)
			neighbour.neighbour_mask = neighbour.neighbour_mask & ~(bit << ((4+side)%8))
			library.update_tile_model(neighbour)
		else:
			neighbour_mask = neighbour_mask | (bit << side)
			neighbour.neighbour_mask = neighbour.neighbour_mask | (bit << ((4+side)%8))
			library.update_tile_model(neighbour)
	library.update_tile_model(self)
