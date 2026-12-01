extends Node2D

@onready var catalog_audio_player := $CatalogAudioPlayer

func _ready() -> void:
	$Interactable.interacted.connect(_on_interacted)

func _on_interacted() -> void:
	catalog_audio_player.play()
	Events.catalog_insects.emit()
