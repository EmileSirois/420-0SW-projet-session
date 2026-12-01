extends Control
class_name InstructionsMenu

signal closed

@onready var back_button: Button = %BackButton
@onready var text: RichTextLabel = %Text

func _ready() -> void:
	back_button.pressed.connect(_close)
	back_button.grab_focus()   # navigable à la manette ou au clavier
	text.text = _build_text()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_close()
		get_viewport().set_input_as_handled()

func _close() -> void:
	closed.emit()
	queue_free()

func _key_name(action: String) -> String:
	var events := InputMap.action_get_events(action)
	if events.is_empty():
		return "?"
	return events[0].as_text().replace(" (Physical)", "")

func _build_text() -> String:
	return "\n".join([
		"[b]Se déplacer (haut, gauche, bas, droite)[/b] : %s %s %s %s" % [
			_key_name("Up"), _key_name("Left"), _key_name("Down"), _key_name("Right")],
		"[b]Interagir[/b] : %s (près d'un arbre qui scintille)" % _key_name("Interact"),
		"[b]Ouvrir l'almanach[/b] : %s" % _key_name("Inventory"),
		"[b]Couper le son[/b] : %s" % _key_name("Mute"),
		"",
		"Approche-toi d'un arbre qui scintille et interagis pour capturer un insecte. \n"
		+ "Interragis avec la porte de la maison pour aller dans la maison et hors de la maison. \n"
		+ "Interragis avec la table dans la maison pour vider ton inventaire et documenter les insectes collectés. \n"
		+ "Chaque insecte découvert complète les pages de ton almanach. \n"
		+ "Certains insectes sont spécifiques à certaine endroits, utilise ton almanach pour les trouver!",
	])
