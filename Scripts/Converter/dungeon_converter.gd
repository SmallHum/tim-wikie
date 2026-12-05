extends Node2D

@onready var map_converter: Node = $"../VBoxContainer/HBoxContainer/MapContainer/Map/MapConverter"
@onready var tileset_converter: Node = $"../VBoxContainer/HBoxContainer/Tileset/TilesetConverter"

@export var test_unpack: DungeonResource

func _ready() -> void:
	await $"../VBoxContainer/HBoxContainer".ready
	unpack(test_unpack)

func unpack(dungeon_resource: DungeonResource):
	map_converter.unpack(dungeon_resource.map)
	tileset_converter.unpack(dungeon_resource.tileset)

func pack() -> DungeonResource:
	var result: DungeonResource = DungeonResource.new()
	
	result.map = map_converter.pack()
	result.tileset = tileset_converter.pack()
	
	return result
