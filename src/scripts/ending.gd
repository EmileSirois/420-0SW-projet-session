extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_restart_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game_loop.tscn")

func _on_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _on_quit_btn_pressed() -> void:
	get_tree().quit()
