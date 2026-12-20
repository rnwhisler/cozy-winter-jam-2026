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
	await beginningSequence()
	print("finished beginning sequence")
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
	pass;

func on_room_cleared(room: Room) -> void:
	var dialoguePlayer = $Player/CanvasLayer2/DialoguePlayer
	if(room == tutorial_room):
			await dialoguePlayer.playMsg("'Twas spotted in the distance...");
			await dialoguePlayer.playMsg("A darkness shrouded house...");
			await dialoguePlayer.playMsg("And it's hearth isn't stirring?");
			await dialoguePlayer.playMsg("That's a job for this mouse!");
			$Player/Camera2D/ColorRect/AnimationPlayer.play("fade");
			await get_tree().create_timer(2).timeout
			await dialoguePlayer.playerDone();
			$Player/FireLight.show();
			print("Player Dying");
			$Player.respawn();
			$Player/Camera2D/ColorRect/AnimationPlayer.play_backwards("fade");
			
			await dialoguePlayer.playMsg("Wow, this is a big house.");
			await dialoguePlayer.playMsg("I feel an evil in this house there must be shadows nearby.");
			await dialoguePlayer.playMsg("They should be no problem for my match.")
			await dialoguePlayer.playerDone();
			
	if(room == living_room):
		await dialoguePlayer.playMsg("This room is lit but there is more work to be done.");
		await dialoguePlayer.playMsg("On to the next room.")
			
	$Player.remove_objectives_ui()
	print("tutorial room cleared")

func beginningSequence() -> void:
	$Player/FireLight.hide();
	var dialoguePlayer = $Player/CanvasLayer2/DialoguePlayer
	await dialoguePlayer.playMsg("With my camp set up for this cold winters night...");
	await dialoguePlayer.playMsg("All that's left to do now is rekindle this light.")
	
	var new_objective: Objective = Objective.new("[light]Light[/light] the [i][shake rate=20.0 level=5][campfire]Campfire[/campfire][/shake][/i]", "The campfire dwindles over time. Kindle it to restore its brilliance!", 1, 0)
	tutorial_room_objectives.append(new_objective)
	new_objective.goal_reached.connect(objective_completed)
	$Player.add_objective_ui(new_objective)
	%CampFireTutorial.fire_stoked.connect(new_objective.increment_progress)


func objective_completed(objective: Objective, goal: int) -> void:
	$Player.complete_objective_ui(objective)
