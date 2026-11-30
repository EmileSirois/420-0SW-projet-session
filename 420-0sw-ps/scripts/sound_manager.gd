extends Node

var master := AudioServer.get_bus_index("Master")
var muted: bool = false:
	set(value):
		muted = value
		AudioServer.set_bus_mute(master, muted)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AudioServer.set_bus_mute(master, muted)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Mute"):
		muted = not muted
			
