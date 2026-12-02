extends Control

@onready var cap_button := %CapBtn

func _on_cap_btn_pressed():
	Events.capture_complete.emit()

func display():
	show()
	cap_button.grab_focus()
