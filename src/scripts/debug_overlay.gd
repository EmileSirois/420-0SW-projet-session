extends CanvasLayer

var _label: Label
var _timer: Timer
var _mem_min := INF
var _mem_max := 0.0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS   # continue de fonctionner en pause
	layer = 128                               # au-dessus du HUD et du livre

	_label = Label.new()
	_label.position = Vector2(8, 8)
	_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_label.add_theme_color_override("font_color", Color.WHITE)
	_label.add_theme_color_override("font_outline_color", Color.BLACK)
	_label.add_theme_constant_override("outline_size", 4)
	add_child(_label)

	# on rafraîchit 4 fois par seconde : lisible et peu coûteux
	_timer = Timer.new()
	_timer.wait_time = 0.25
	_timer.timeout.connect(_update_text)
	add_child(_timer)

	visible = false

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo \
			and event.keycode == KEY_F12:
		
		visible = not visible
		if visible:
			_timer.start()
			_update_text()
		else:
			_timer.stop()
		get_viewport().set_input_as_handled()

func _update_text() -> void:
	var mem := float(OS.get_static_memory_usage())
	_mem_min = minf(_mem_min, mem)
	_mem_max = maxf(_mem_max, mem)

	_label.text = "FPS : %d\nMémoire : %s\nMin : %s\nMax : %s" % [
		Engine.get_frames_per_second(),
		String.humanize_size(int(mem)),
		String.humanize_size(int(_mem_min)),
		String.humanize_size(int(_mem_max)),
	]
