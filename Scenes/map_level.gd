extends Node2D

var tutorial_room_objectives: Array[Objective] = []
var living_room_objectives: Array[Objective] = []
var kitchen_room_objectives: Array[Objective] = []
var bed_room_objectives: Array[Objective] = []

var tutorial_room: Room
var living_room: Room
var kitchen_room: Room
var bed_room: Room

func _init() -> void:
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func create_room_objectives(room: Room) -> void:
	var objective: Objective
	
	if room == tutorial_room:
		pass
		#objective = Objective("Light the Campfire", "The campfire dwindles over time. Kindle it to restore its brilliance!", 1, 0).new()
