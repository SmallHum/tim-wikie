extends TileModelGetter
class_name TileModelGetterBlob

func get_model(tile_space: TileSpace) -> Node3D:
	#print("GETTING ssMODEL FOR ", tile_space.BLOB_LOOKUP[tile_space.neighbour_mask])
	return get_child(tile_space.BLOB_LOOKUP[tile_space.neighbour_mask])
