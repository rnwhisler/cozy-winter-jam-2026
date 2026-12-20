extends Node2D

var tutorial_room_objectives: Array[Objective] = []
var living_room_objectives: Array[Objective] = []
var kitchen_room_objectives: Array[Objective] = []
var bed_room_objectives: Array[Objective] = []

var tutorial_room: Room
var living_room: Room
var kitchen_room: Room
var bed_room: Room

func _ready() -> void:
	create_room_objectives(tutorial_room)
	
	tutorial_room = Room.new(tutorial_room_objectives)
	tutorial_room.room_cleared.connect(on_room_cleared)
	
	living_room = Room.new(living_room_objectives)
	living_room.update_size($LivingRoomBounds/CollisionShape2D.shape.size)
	living_room.position = $LivingRoomBounds.position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func create_room_objectives(room: Room) -> void:
	if room == tutorial_room:
		var new_objective: Objective = Objective.new("Light the Campfire", "The campfire dwindles over time. Kindle it to restore its brilliance!", 1, 0)
		tutorial_room_objectives.append(new_objective)
		%CampFireTutorial.fire_stoked.connect(new_objective.increment_progress)


func on_room_cleared(room: Room) -> void:
	var dialoguePlayer = $Player/CanvasLayer2/Dialogue_Player
	if(room == tutorial_room):
			await dialoguePlayer.playMsg("Oh there is a house over there.");
			await dialoguePlayer.playMsg("I wonder why there is a house all the way out here");
			await dialoguePlayer.playMsg("I need to go do my job and light the hearth");
			$Player/Camera2D/ColorRect/AnimationPlayer.play("fade");
			await get_tree().create_timer(2).timeout
			print("Player Dying");
			$Player.respawn();
			$Player/Camera2D/ColorRect/AnimationPlayer.play_backwards("fade");

	
	print("tutorial room cleared")

func beginningSequence() -> void:
	var dialoguePlayer = $Player/CanvasLayer2/Dialogue_Player
	await dialoguePlayer.playMsg("Text about camping");
	await dialoguePlayer.playMsg("Oh no the campfire is dimming :(.")
	
	var new_objective: Objective = Objective.new("Light the Campfire", "The campfire dwindles over time. Kindle it to restore its brilliance!", 1, 0)
	tutorial_room_objectives.append(new_objective)
	%CampFireTutorial.fire_stoked.connect(new_objective.increment_progress)
