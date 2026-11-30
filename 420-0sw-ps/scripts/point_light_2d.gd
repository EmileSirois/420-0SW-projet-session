extends PointLight2D

@export var base_energy := 1.3
@export var energy_variation := 0.3
@export var base_scale := 5.0
@export var scale_variation := 0.25
@export var speed := 3.0

var _noise := FastNoiseLite.new()
var _t := 0.0

func _ready() -> void:
	_noise.seed = randi()
	_noise.frequency = 0.5

func _process(delta: float) -> void:
	_t += delta * speed
	var n := _noise.get_noise_1d(_t)          # valeur entre -1 et 1
	energy = base_energy + n * energy_variation
	texture_scale = base_scale + n * scale_variation
