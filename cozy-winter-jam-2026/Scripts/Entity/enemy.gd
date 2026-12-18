class_name Enemy extends Entity

var target: Player

var attack_speed : float;

func _init() -> void:
	init_enemy_stats()


func init_enemy_stats() -> void:
	damage = 1.0
	health = 5.0
	move_speed = 100.0
	attack_speed = 1.0;
	
func despawn() -> void:
	queue_free()
	
func handle_death() -> void:
	super.handle_death()
	print("EnemyDying")
	despawn()


func _ready() -> void:
	super()

func _process(_delta: float) -> void:
	#super()
	_attack_process(_delta)
	var hurtboxes: Array = %DetectionArea.get_overlapping_areas()
	
	if hurtboxes.size() > 0:
		target = hurtboxes[0].get_parent()
		move_toward_player(_delta)
		state = State.ATTACK
		
	else:
		state = State.IDLE
		target = null
		
func prepareAttack() -> void:
	await get_tree().create_timer(1).timeout;

func handle_attack() -> bool:
	await prepareAttack();
	return false;
	
func _attack_process(_delta: float) -> void:
	super._attack_process(_delta)
	await handle_attack()

func _physics_process(_delta: float) -> void:
	super(_delta)

func move_toward_player(_delta: float) -> void:
	var direction = (target.position - position).normalized()
	position += direction * move_speed * _delta
	
	
