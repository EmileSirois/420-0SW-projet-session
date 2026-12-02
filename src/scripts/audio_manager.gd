extends Node


@onready var SPARKLE_AUDIO := preload("res://assets/audio/universfield-magic-spell-02-250240.mp3")



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func play_sfx(audio: AudioStream):
	if audio == null:
		return
	
	var audio_player = AudioStreamPlayer.new()
	
	audio_player.stream = audio
	audio_player.bus = "SFX"
	
	add_child(audio_player)
	
	audio_player.finished.connect(audio_player.queue_free)
	audio_player.play()
