class_name Player
extends Entity

var move_direction: Vector2

@onready var hud: PlayerUI = $CanvasLayer

func _init() -> void:
	init_player_stats()
	

func _process(_delta: float) -> void:
	super._process(_delta)
	if(state == State.IDLE):
		if ($AnimatedSprite2D.animation != "idle_front"):
			$AnimatedSprite2D.play("idle_front")

func init_player_stats() -> void:
	move_speed = 300.0
	damage = 1.0

func init_ui() -> void:
	update_ui(health, MAXHEALTH) #should be equal values


func _ready() -> void:
	super()
	init_ui()

	
func respawn() -> void:
	var respawnManager = $RespawnManager;
	var respawnPosition = respawnManager.currentRespawn;
	init_player_stats();
	position = respawnPosition;
	
func handle_death() -> void:
	super.handle_death();
	print("Player Dying")
	respawn();
	
func handle_attack() -> bool:
	if(state == State.ATTACK):
		return false;
	if(Input.is_action_just_pressed("Attack")):
		state = State.ATTACK
		$AnimatedSprite2D.play("swing_front");
		var enemyHit : bool = false;
		var mouse_pos = get_global_mouse_position();
		var player_pos = global_position
		var mouseAngle : float = atan2((mouse_pos.y - player_pos.y), (mouse_pos.x - player_pos.x));
		enemyHit = await $Hitbox.attack(mouseAngle);
		print(enemyHit);
		
		await $AnimatedSprite2D.animation_finished;
		state = State.IDLE;
		return enemyHit;
	return false;
		

func _attack_process(_delta: float) -> void:
	super._attack_process(_delta)
	#print("Attack process")
	handle_attack();

func _physics_process(_delta: float) -> void:
	#print("Physics Process");
	handle_movement()
	super(_delta)


func handle_movement() -> void:
	move_direction.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
	move_direction.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
	set_velocity(move_direction.normalized() * move_speed)

func _setHealth(amount : float) -> void:
	var old_health: float = health
	super(amount)
	update_ui(old_health, health)
	

func update_ui(old_health: float, new_health: float) -> void:
	print("update_ui function called")
	if hud is PlayerUI:
		print("hud is playerui")
	hud.updateHealth(old_health, new_health)
