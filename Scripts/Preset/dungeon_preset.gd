extends Node3D
class_name DungeonPreset

static var instance: DungeonPreset

@export var ideal_map: DungeonResource
@export var blank_map: DungeonResource
@export var dungeon_converter: Node2D

func _ready() -> void:
	instance = self
	await get_tree().process_frame
	dungeon_converter.unpack(blank_map)
	CurrentScene.instance.fourbythree()
