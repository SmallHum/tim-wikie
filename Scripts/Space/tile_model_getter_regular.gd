extends TileModelGetter
class_name TileModelGetterRegular

@warning_ignore("unused_parameter")
func get_model(tile_space: TileSpace) -> Node3D:
	return get_child(0)
