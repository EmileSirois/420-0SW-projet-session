class_name MainMenu
extends Control

@onready var start_button : Button = %StartButton
@onready var options_button : Button = %OptionsButton
@onready var quit_button : Button = %QuitButton
@onready var instructions_button : Button = %InstructionsButton
@onready var options_menu : OptionsMenu = $OptionsMenu
@onready var menu_container := %BaseMenuContainer
const INSTRUCTIONS_SCENE := preload("res://scenes/instructions_menu.tscn")

var _instructions: Control

func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed)
	options_button.pressed.connect(_on_options_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	instructions_button.pressed.connect(_on_instructions_pressed)
	options_menu.closed.connect(_on_options_closed)
	start_button.grab_focus()

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game_loop.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_options_pressed() -> void:
	menu_container.hide()
	options_menu.open()

func _on_options_closed() -> void:
	menu_container.show()
	options_button.grab_focus()
	
func _on_instructions_pressed() -> void:
	menu_container.hide()
	if is_instance_valid(_instructions):
		return   # déjà ouverte : évite les doublons
	_instructions = INSTRUCTIONS_SCENE.instantiate()
	_instructions.closed.connect(_on_instructions_closed)
	add_child(_instructions)

func _on_instructions_closed() -> void:
	menu_container.show()
	instructions_button.grab_focus()
