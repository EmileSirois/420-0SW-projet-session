class_name OptionsMenu
extends Control

signal closed

@onready var master_volume_slider: HSlider = %MasterVolumeSlider
@onready var sfx_volume_slider: HSlider = %SFXVolumeSlider
@onready var ambient_volume_slider: HSlider = %AmbientVolumeSlider
@onready var back_button: Button = %BackButton

func _ready() -> void:
	_setup_slider(master_volume_slider, "Master")
	_setup_slider(sfx_volume_slider, "SFX")
	_setup_slider(ambient_volume_slider, "Ambient")
	back_button.pressed.connect(_on_back_pressed)

func open() -> void:
	show()
	master_volume_slider.grab_focus()

func _setup_slider(slider: HSlider, bus_name: String) -> void:
	var bus := AudioServer.get_bus_index(bus_name)
	if bus == -1:
		push_warning("Bus audio introuvable : %s" % bus_name)
		slider.editable = false
		return

	slider.min_value = 0.0
	slider.max_value = 1.0
	slider.step = 0.01

	# affiche le volume actuel du bus, sans déclencher le signal
	slider.set_value_no_signal(db_to_linear(AudioServer.get_bus_volume_db(bus)))

	slider.value_changed.connect(_on_volume_changed.bind(bus))

func _on_volume_changed(value: float, bus: int) -> void:
	AudioServer.set_bus_volume_db(bus, linear_to_db(value))

func _on_back_pressed() -> void:
	hide()
	closed.emit()
