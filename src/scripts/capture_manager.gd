extends Node

var inventory := Inventory.new()
var tree_array : Array
var game_loop: GameLoop

@export var insects : Array[Insect] = []

@onready var cap_audio := preload("res://assets/audio/universfield-magic-spell-02-250240.mp3")

const POND_BIOME := preload("res://ressources/biomes/biome_pond.tres")
const FLOWER_FIELD_BIOME := preload("res://ressources/biomes/biome_flower_field.tres")
const FOREST_BIOME := preload("res://ressources/biomes/biome_forest.tres")

var rng = RandomNumberGenerator.new()

# TODO :
	# Selectionner aléatoirement des arbres qui seront availlable pour la capture
	# Lorsqu'une capture est terminée, ajouter l'insecte capturé à l'inventaire
	#  

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Events.catalog_insects.connect(catalog)
	fetch_insects()

func fetch_insects():
	var dir := DirAccess.open("res://ressources/insects/")
	if dir == null:
		print("Dossier insectes introuvable")
		return
	
	for file in dir.get_files():
		file = file.trim_suffix(".remap")
		var res := load("res://ressources/insects/".path_join(file))
		insects.append(res)

func capture_complete(biome: Biome):
	var availlable_insects := biome.possible_insects
	
	var selected_insect : Insect
	
	if availlable_insects is Array:
		selected_insect = availlable_insects.pick_random()
	
	inventory.add_item(selected_insect)
	
	AudioManager.play_sfx(cap_audio)
	
func catalog():
	for item in inventory.items:
		item.collected_amount += 1
		item.discovered = true
		Events.update_catalog.emit()

	inventory.empty()
	verify_completion()

func verify_completion():
	var complete := true
	
	for i in insects:
		if !i.discovered:
			complete = false
	
	if complete:
		get_tree().change_scene_to_file("res://scenes/ending.tscn")

func select_trees():
	tree_array = get_tree().get_nodes_in_group("trees")
	#for t in tree_array:
		#t.capturable = true
	var pondTrees := game_loop.pondInterractables.map(func(i): return i.get_parent() if i is Interactable else null)
	var flowerFieldTrees := game_loop.flowerFieldInterractables.map(func(i): return i.get_parent() if i is Interactable else null)
	
	const odds := 3
	
	for t in pondTrees:
		t.biome = POND_BIOME
		
		var can_capture = rng.randi_range(0, odds)
		
		if can_capture == 1:
			t.capturable = true
		
	for t in flowerFieldTrees:
		if t is Trees:
			t.biome = FLOWER_FIELD_BIOME
			
			var can_capture = rng.randi_range(0, odds)
		
			if can_capture == 1:
				t.capturable = true
	
	for t in tree_array:
		if t.biome == null:
			t.biome = FOREST_BIOME
			
			var can_capture = rng.randi_range(0, odds)
		
			if can_capture == 1:
				t.capturable = true
