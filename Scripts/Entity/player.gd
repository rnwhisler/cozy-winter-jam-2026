class_name Player
extends Entity

var move_direction: Vector2

const MAXHEALTH : float = 10.0;


func _init() -> void:
	init_player_stats()


func init_player_stats() -> void:
	move_speed = 300.0
	damage = 1.0
	health = MAXHEALTH
	


func _ready() -> void:
	super()
	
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
	if(Input.is_action_just_pressed("Attack")):
		var enemyHit : bool = false;
		var mouse_pos = get_global_mouse_position();
		var player_pos = global_position
		var mouseAngle : float = atan2((mouse_pos.y - player_pos.y), (mouse_pos.x - player_pos.x));
		enemyHit = await $Hitbox.attack(mouseAngle);
		print(enemyHit);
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
