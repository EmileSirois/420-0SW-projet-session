class_name PauseMenu
extends CanvasLayer

@onready var resume_button : Button = %ResumeButton
@onready var options_button : Button = %OptionsButton
@onready var main_menu_button : Button = %MainMenuButton
@onready var options_menu : OptionsMenu = $OptionsMenu
@onready var pause_menu_container : CenterContainer = %PauseMenuContainer

func _ready() -> void:
	hide()
	resume_button.grab_focus()
	resume_button.pressed.connect(resume)
	options_button.pressed.connect(_on_pause_menu_button_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	options_menu.closed.connect(options_closed)

func _unhandled_input(event : InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if visible:
			resume()
		else:
			pause()
		get_viewport().set_input_as_handled()

func pause() -> void:
	get_tree().paused = true
	show()
	resume_button.grab_focus()

func resume() -> void:
	get_tree().paused = false
	options_menu.hide()
	hide()

func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _on_pause_menu_button_pressed() -> void:
	pause_menu_container.hide()
	options_menu.open()

func options_closed() -> void:
	pause_menu_container.show()
	options_button.grab_focus()
	
