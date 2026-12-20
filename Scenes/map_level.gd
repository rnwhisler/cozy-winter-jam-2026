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
	living_room.room_cleared.connect(on_room_cleared)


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
			
			var new_objective: Objective = Objective.new("[light]Light[/light] the [i][shake rate=20.0 level=5][campfire]Fireplace[/campfire][/shake][/i]", "Restore the fire in the fireplace.", 1, 0)
			living_room_objectives.append(new_objective)
			new_objective.goal_reached.connect(objective_completed)
			$Player.add_objective_ui(new_objective)
			$FirePlace.livingRoom_stoked.connect(new_objective.increment_progress)

			
	if(room == living_room):
		await dialoguePlayer.playMsg("This room is lit but there is more work to be done.");
		await dialoguePlayer.playMsg("On to the next room.")
		$Player/RespawnManager.currentRespawn = $Player/RespawnManager/RespawnPoint2.position
		$Player/Camera2D/ColorRect/AnimationPlayer.play("fade");
		await get_tree().create_timer(2).timeout
		await dialoguePlayer.playerDone();
		$Player.respawn();
		$Player/Camera2D/ColorRect/AnimationPlayer.play_backwards("fade");
		
		await dialoguePlayer.playMsg("This looks like a kitchen it smells good");
		await dialoguePlayer.playMsg("Oh no what is wrong with this gingerbread.");
		await dialoguePlayer.playMsg("Say something about the puzzle whis made");
		
		await dialoguePlayer.playerDone();
		
		var new_objective: Objective = Objective.new("[light]Light[/light] the [i][shake rate=20.0 level=5][campfire]Stove[/campfire][/shake][/i]", "Restore the fire in the stove.", 1, 0)
		tutorial_room_objectives.append(new_objective)
		new_objective.goal_reached.connect(objective_completed)
		$Player.add_objective_ui(new_objective)
		$Stove.stove_stoked.connect(new_objective.increment_progress)

		
	if(room == kitchen_room):
		await dialoguePlayer.playMsg("I cleared the the kithen it looks like this next room is a bedroom.");
		await dialoguePlayer.playMsg("I hear growling I hope whoever is in there is safe.");
		$Player/RespawnManager.currentRespawn = $Player/RespawnManager/RespawnPoint3.position
		$Player/Camera2D/ColorRect/AnimationPlayer.play("fade");
		await get_tree().create_timer(2).timeout
		await dialoguePlayer.playerDone();
		$Player.respawn();
		$Player/Camera2D/ColorRect/AnimationPlayer.play_backwards("fade");
		
		await dialoguePlayer.playMsg("What is that horrible beast?.");
		await dialoguePlayer.playMsg("Heroic text here or something");
	
	if(room == bed_room):
		await dialoguePlayer.playMsg("Victory!");
		await dialoguePlayer.playMsg("How is this person still asleep?");
		await dialoguePlayer.playMsg("Well now that they are warm I should leave and let them rest");
		await dialoguePlayer.playMsg("No reason for them to know I was here");
		$Player/RespawnManager.currentRespawn = $Player/RespawnManager/RespawnPoint4.position
		$Player/Camera2D/ColorRect/AnimationPlayer.play("fade");
		await get_tree().create_timer(2).timeout
		await dialoguePlayer.playerDone();
		$Player.respawn();
		$Player/Camera2D/ColorRect/AnimationPlayer.play_backwards("fade");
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
