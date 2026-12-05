extends CharacterBody3D
class_name Interactible

@export var description: String
@onready var message: InteractionMessage = $"Message"

func _ready() -> void:
	message.visible = false

func interact() -> void:
	pass
