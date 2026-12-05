extends Dialogable
class_name Tolyan

@export var probka_node: Interactible
@export var target_probka_position: Node3D

@export var new_dialogues: Array[String]
@export var new_audios: Array[AudioStream]

@export var particles: GPUParticles3D

@export var ambient_player: AudioStreamPlayer3D

var reached: bool = false

func final() -> void:
	if reached: return
	reached = true
	probka_node.global_position = target_probka_position.global_position
	dialogues = new_dialogues
	audios = new_audios

func proceed() -> void:
	ambient_player.play()
	particles.emitting = true
	await get_tree().create_timer(1.2).timeout
	particles.emitting = false
