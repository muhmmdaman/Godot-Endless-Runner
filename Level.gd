extends Node3D

@export var modules : Array[PackedScene] = []

var amnt = 2
var rng = RandomNumberGenerator.new()
var offset = 9.5

func _ready():
	for n in range(amnt):
		spawnModule(n * offset)

func _process(_delta):
	pass

func spawnModule(n):
	if modules.is_empty():
		print("ERROR: No scenes assigned!")
		return

	rng.randomize()

	var num = rng.randi_range(0, modules.size() - 1)

	var instance = modules[num].instantiate()
	instance.position.x = n

	add_child(instance)
