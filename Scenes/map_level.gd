extends Node2D

var tutorial_room_objectives: Array[Objective] = []
var living_room_objectives: Array[Objective] = []
var kitchen_room_objectives: Array[Objective] = []
var bed_room_objectives: Array[Objective] = []

var tutorial_room: Room
var living_room: Room
var kitchen_room: Room
var bed_room: Room

var temp_objective: Objective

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
	
	kitchen_room = Room.new(kitchen_room_objectives)
	kitchen_room.room_cleared.connect(on_room_cleared)
	
	bed_room = Room.new(bed_room_objectives)
	bed_room.room_cleared.connect(on_room_cleared)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func create_room_objectives(room: Room) -> void:
	pass;

func on_room_cleared(room: Room) -> void:
	var dialoguePlayer = $Player/CanvasLayer2/DialoguePlayer
	if(room == tutorial_room):
		print("Tutorial room objective size: ", tutorial_room.objectives.size())
		await dialoguePlayer.playMsg("'Twas spotted in the distance...");
		await dialoguePlayer.playMsg("A darkness shrouded house...");
		await dialoguePlayer.playMsg("And it's hearth isn't stirring?");
		await dialoguePlayer.playMsg("That's a job for this mouse!");
		$Player/Camera2D/ColorRect/AnimationPlayer.play("fade");
		await get_tree().create_timer(2).timeout
		await dialoguePlayer.playerDone();
		$Player/FireLight.show();
		$Player/RespawnManager.currentRespawn = $Player/RespawnManager/RespawnPoint.position
		print("Player Dying");
		$Player.remove_objectives_ui()
		$Player.respawn();
		$Player/Camera2D/ColorRect/AnimationPlayer.play_backwards("fade");
		
		await dialoguePlayer.playMsg("It seems many shadows have taken hold of this dwelling.");
		var new_objective2: Objective = Objective.new("Exterminate the shadows", "", 4, 0)
		living_room_objectives.append(new_objective2)
		living_room.init_objective(new_objective2)
		new_objective2.goal_reached.connect(objective_completed)
		$Player.add_objective_ui(new_objective2)
		temp_objective = new_objective2
		$EnemyType1.death.connect(handle_enemy_death)
		$EnemyType2.death.connect(handle_enemy_death)
		$EnemyType3.death.connect(handle_enemy_death)
		$EnemyType4.death.connect(handle_enemy_death)
			
		await dialoguePlayer.playMsg("But with my trusty match I'll take charge of their felling.");
		await dialoguePlayer.playerDone();
		var new_objective: Objective = Objective.new("[light]Light[/light] the [i][shake rate=20.0 level=5][campfire]Fireplace[/campfire][/shake][/i]", "Restore the fire in the fireplace.", 1, 0)
		living_room_objectives.append(new_objective)
		living_room.init_objective(new_objective)
		new_objective.goal_reached.connect(objective_completed)
		$Player.add_objective_ui(new_objective)
		$FirePlace.livingRoom_stoked.connect(new_objective.increment_progress)
			
			
	if(room == living_room):
		print("living room cleared")
		await dialoguePlayer.playMsg("This room is lit but there is more work to be done.");
		await dialoguePlayer.playMsg("Till the whole house is bright, onward I will run.")
		$Player/RespawnManager.currentRespawn = $Player/RespawnManager/RespawnPoint2.position
		$Player/Camera2D/ColorRect/AnimationPlayer.play("fade");
		await get_tree().create_timer(2).timeout
		await dialoguePlayer.playerDone();
		$Player.remove_objectives_ui()
		$Player.respawn();
		$Player/Camera2D/ColorRect/AnimationPlayer.play_backwards("fade");
		
		var new_objective: Objective = Objective.new("[light]Light[/light] the [i][shake rate=20.0 level=5][campfire]Stove[/campfire][/shake][/i]", "Restore the fire in the fireplace.", 1, 0)
		kitchen_room_objectives.append(new_objective)
		kitchen_room.init_objective(new_objective)
		new_objective.goal_reached.connect(objective_completed)
		$Player.add_objective_ui(new_objective)
		$Stove.stove_stoked.connect(new_objective.increment_progress)
		
		var new_objective2: Objective = Objective.new("[font_size=28]Munch the Gingerbreads[/font_size]", "", 5, 0)
		kitchen_room_objectives.append(new_objective2)
		kitchen_room.init_objective(new_objective2)
		new_objective2.goal_reached.connect(objective_completed)
		$Player.add_objective_ui(new_objective2)
		temp_objective = new_objective2
		$Enemy_Type_2.death.connect(handle_enemy_death)
		$Enemy_Type_3.death.connect(handle_enemy_death)
		$Enemy_Type_4.death.connect(handle_enemy_death)
		$Enemy_Type_5.death.connect(handle_enemy_death)
		$Enemy_Type_6.death.connect(handle_enemy_death)
		
		await dialoguePlayer.playMsg("After that last battle, a snack would be nice...");
		
		
		await dialoguePlayer.playMsg("Is that gingerbread moving!? There's no rest for good mice.");
		
		
		await dialoguePlayer.playerDone();
		
	if(room == kitchen_room):
		await dialoguePlayer.playMsg("In the room up ahead I can hear something growl.");
		await dialoguePlayer.playMsg("It sounds like the calls of a beast most foul.");
		
		$Player/RespawnManager.currentRespawn = $Player/RespawnManager/RespawnPoint3.position
		$Player/Camera2D/ColorRect/AnimationPlayer.play("fade");
		await get_tree().create_timer(2).timeout
		await dialoguePlayer.playerDone();
		$Player.remove_objectives_ui()
		$Player.respawn();
		$Player/Camera2D/ColorRect/AnimationPlayer.play_backwards("fade");
		
		var new_objective2: Objective = Objective.new("[font_size=40][b][i][shake rate=25 level=10][color=red]Slaughter Krampus[/color][/shake][/i][/b][/font_size]", "", 1, 0)
		bed_room_objectives.append(new_objective2)
		bed_room.init_objective(new_objective2)
		new_objective2.goal_reached.connect(objective_completed)
		$Player.add_objective_ui(new_objective2)
		temp_objective = new_objective2
		$Boss.death.connect(handle_enemy_death)
		await dialoguePlayer.playMsg("I'll rid you from this place, as fast as I can!");
		
		await dialoguePlayer.playMsg("What buisness have you tormenting the homes of man?");
		
	
	if(room == bed_room):
		$FirePlace2.show();
		await dialoguePlayer.playMsg("With the shadows banished, and the hearth now ablaze...");
		await dialoguePlayer.playMsg("I'll take my leave, with no more delays.");
		await dialoguePlayer.playMsg("For this house and others, when they run low on light...");
		await dialoguePlayer.playMsg("May there be fires to all, and to all a warm night.");
		$Player/RespawnManager.currentRespawn = $Player/RespawnManager/RespawnPoint4.position
		$Player/Camera2D/ColorRect/AnimationPlayer.play("fade");
		await get_tree().create_timer(2).timeout
		await dialoguePlayer.playerDone();
		$Player.respawn();
		$Player/Camera2D/ColorRect/AnimationPlayer.play_backwards("fade");
		$Player/CanvasLayer2/DialoguePlayer/RichTextLabel.fit_content = true;
		await dialoguePlayer.playMsg("Credits: \n\nProgrammers:\n\tJaxon Miller\n\tRyan Whisler\nArtist:\n\tJonathan Wieman\nWriting:\n\tAlexander Wells\n Thanks for playing!\nWe will now divide by 0 to crash the game.");
		var x : int = 0;
		await get_tree().create_timer(3).timeout;
		var y : int = 1 / x;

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

func handle_enemy_death(enemy: Entity) -> void:
	temp_objective.increment_progress()
