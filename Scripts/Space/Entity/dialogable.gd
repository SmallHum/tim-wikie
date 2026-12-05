extends Interactible
class_name Dialogable

@export var dialogue_window: Label3D
@export var player: AudioStreamPlayer3D

@export var dialogues: Array[String]
@export var audios: Array[AudioStream]

var current: int = -1

func _ready() -> void:
	super._ready()
	dialogue_window.visible = false

func display_text(text: String, stream: AudioStream) -> void:

	dialogue_window.text = ""
	
	player.stream = stream
	player.play()

	var i: int = 0
	var current_memoty: int = current
	for character in text:
		if current != current_memoty: return
		i += 1
		await get_tree().create_timer(0.03).timeout
		dialogue_window.text = text.substr(0, i)

func interact() -> void:
	current += 1
	if current == 0:
		dialogue_window.visible = true
		display_text(dialogues[current], audios[current])
	elif current < dialogues.size():
		display_text(dialogues[current], audios[current])
	if current == dialogues.size():
		final()
		dialogue_window.visible = false
		player.stop()
		current = -1

func final() -> void:
	pass
