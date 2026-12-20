class_name Enemy extends Entity

var target: Player

var attack_speed : float;

var time_passed_since_attack : float = 0;
func _init() -> void:
	init_enemy_stats()


func init_enemy_stats() -> void:
	damage = 1.0
	MAXHEALTH = 5.0
	_setHealth(MAXHEALTH)
	move_speed = 0.0
	attack_speed = 2.0
	state = State.IDLE
	
func despawn() -> void:
	await get_tree().create_timer(0.1).timeout
	queue_free()
	
func handle_death() -> void:
	super.handle_death();
	if($AnimatedSprite2D.sprite_frames.has_animation("death")):
		$AnimatedSprite2D.play("death");
		await $AnimatedSprite2D.animation_finished;
	print("EnemyDying")
	despawn()


func _ready() -> void:
	super()

func _process(_delta: float) -> void:
	#super._process(_delta);
	if(time_passed_since_attack >= attack_speed):
		_attack_process(_delta);
		time_passed_since_attack = 0;
	time_passed_since_attack += _delta;
	var hurtboxes: Array = %DetectionArea.get_overlapping_areas()
	
	if hurtboxes.size() > 0:
		target = hurtboxes[0].get_parent()
		move_toward_player(_delta)
		state = State.ATTACK
		
	else:
		state = State.IDLE
		target = null
		
func prepareAttack() -> void:
	pass

func handle_attack() -> bool:
	await prepareAttack();
	return false;
	
func _attack_process(_delta: float) -> void:
	super._attack_process(_delta)
	await handle_attack()

func _physics_process(_delta: float) -> void:
	super(_delta)

func move_toward_player(_delta: float) -> void:
	if(state == State.DEATH):
		return;
	var direction = (target.position - position).normalized()
	
	if(direction.x == 0 and direction.y == 0):
		setState(State.IDLE);
	else:
		if(abs(direction.x) > abs(direction.y) and direction.x > 0):
			facing_direction = Vector2(1, 0);
		if(abs(direction.x) > abs(direction.y) and direction.x < 0):
			facing_direction = Vector2(-1, 0);
		if(abs(direction.x) < abs(direction.y) and direction.y > 0):
			facing_direction = Vector2(0, -1);
		if(abs(direction.x) < abs(direction.y) and direction.y < 0):
			facing_direction = Vector2(0, 1);
			
		setState(State.RUN);
		
	position += direction * move_speed * _delta
