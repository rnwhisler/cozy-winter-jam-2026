class_name Player
extends Entity

@onready var hud: PlayerUI = %CanvasLayer

func _init() -> void:
	init_player_stats()
	

func _process(_delta: float) -> void:
	super._process(_delta)
	updateAnimation()

func init_player_stats() -> void:
	move_speed = 300.0
	damage = 1.0
	state = State.IDLE
	
func init_ui() -> void:
	_setHealth(MAXHEALTH);
	update_ui_max_health()
	update_ui()

func _ready() -> void:
	super()
	init_ui()
	remove_objectives_ui()

	
func respawn() -> void:
	var respawnManager = $RespawnManager;
	var respawnPosition = respawnManager.currentRespawn;
	position = respawnPosition;
	$Hurtbox.monitorable = true
	init_player_stats();
	init_ui()
	
	
func handle_death() -> void:
	super.handle_death();
	$AnimatedSprite2D.play("death");
	await $AnimatedSprite2D.animation_finished;
	
	$Camera2D/ColorRect/AnimationPlayer.play("fade");
	await get_tree().create_timer(2).timeout
	print("Player Dying");
	respawn();
	
	$Camera2D/ColorRect/AnimationPlayer.play_backwards("fade");
	
func handle_attack() -> bool:
	if(state == State.ATTACK):
		return false;
	if(Input.is_action_just_pressed("Attack")):
		setState(State.ATTACK);
		
		
				
		var enemyHit : bool = false;
		var mouse_pos = get_global_mouse_position();
		var player_pos = global_position
		var mouseAngle : float = atan2((mouse_pos.y - player_pos.y), (mouse_pos.x - player_pos.x));
		
		if(state == State.ATTACK and mouseAngle > PI/4 and mouseAngle <= 3*PI/4):
			$AnimatedSprite2D.play("swing_front");
		if(state == State.ATTACK and mouseAngle > -3*PI/4 and mouseAngle <= -PI/4):
			$AnimatedSprite2D.play("swing_back");
		if(state == State.ATTACK and mouseAngle > -PI/4 and mouseAngle <= PI/4):
			$AnimatedSprite2D.flip_h = false;
			$AnimatedSprite2D.play("swing_side");
		if(state == State.ATTACK and (mouseAngle > 3*PI/4 or mouseAngle <= -3*PI/4)):
			$AnimatedSprite2D.flip_h = true;
			$AnimatedSprite2D.play("swing_side");
		
		enemyHit = await $Hitbox.attack(mouseAngle);
		print(enemyHit);
		
		await $AnimatedSprite2D.animation_finished;
		state = State.IDLE;
		return enemyHit;
	return false;
		

func _attack_process(_delta: float) -> void:
	if(state == State.DEATH):
		return;
	super._attack_process(_delta)
	#print("Attack process")
	handle_attack();

func _physics_process(_delta: float) -> void:
	#print("Physics Process");
	if(state == State.DEATH):
		return;
	handle_movement()
	super(_delta)

func updateAnimation() -> void:
	if(state == State.ATTACK):
		return
	# IDLE
	if(state == State.IDLE and facing_direction == Vector2(0, 1)):
		if ($AnimatedSprite2D.animation != "idle_back"):
			$AnimatedSprite2D.play("idle_back")
	if(state == State.IDLE and facing_direction == Vector2(0, -1)):
		if ($AnimatedSprite2D.animation != "idle_front"):
			$AnimatedSprite2D.play("idle_front")
	if(state == State.IDLE and facing_direction == Vector2(1, 0)):
		if ($AnimatedSprite2D.animation != "idle_side"):
			$AnimatedSprite2D.flip_h = false;
			$AnimatedSprite2D.play("idle_side")
	if(state == State.IDLE and facing_direction == Vector2(-1, 0)):
		if ($AnimatedSprite2D.animation != "idle_side"):
			$AnimatedSprite2D.flip_h = true;
			$AnimatedSprite2D.play("idle_side")
	
	#WALK
	if(state == State.RUN and facing_direction == Vector2(0, 1)):
		if ($AnimatedSprite2D.animation != "walk_back"):
			$AnimatedSprite2D.play("walk_back")
	if(state == State.RUN and facing_direction == Vector2(0, -1)):
		if ($AnimatedSprite2D.animation != "walk_front"):
			$AnimatedSprite2D.play("walk_front")
	if(state == State.RUN and facing_direction == Vector2(1, 0)):
		if ($AnimatedSprite2D.animation != "walk_side"):
			$AnimatedSprite2D.flip_h = false;
			$AnimatedSprite2D.play("walk_side")
	if(state == State.RUN and facing_direction == Vector2(-1, 0)):
		if ($AnimatedSprite2D.animation != "walk_side"):
			$AnimatedSprite2D.flip_h = true;
			$AnimatedSprite2D.play("walk_side")

func handle_movement() -> void:
	move_direction.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
	move_direction.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
	if(move_direction.x == 0 and move_direction.y == 0):
		setState(State.IDLE);
	else:
		if(abs(move_direction.x) > abs(move_direction.y) and move_direction.x > 0):
			facing_direction = Vector2(1, 0);
		if(abs(move_direction.x) > abs(move_direction.y) and move_direction.x < 0):
			facing_direction = Vector2(-1, 0);
		if(abs(move_direction.x) < abs(move_direction.y) and move_direction.y > 0):
			facing_direction = Vector2(0, -1);
		if(abs(move_direction.x) < abs(move_direction.y) and move_direction.y < 0):
			facing_direction = Vector2(0, 1);
			
		setState(State.RUN);
	set_velocity(move_direction.normalized() * move_speed);


func _setHealth(amount : float) -> void:
	super(amount)
	print("Health: ", health)
	update_ui()


func update_ui_max_health() -> void:
	hud.set_max_health(MAXHEALTH)
	update_ui()


func update_ui() -> void:
	print("updating ui")
	hud.update_health(health)


func add_objective_ui(objective: Objective) -> void:
	hud.add_objective(objective)


func complete_objective_ui(objective: Objective) -> void:
	hud.complete_objective(objective)


func remove_objectives_ui() -> void:
	hud.remove_all_objectives()
