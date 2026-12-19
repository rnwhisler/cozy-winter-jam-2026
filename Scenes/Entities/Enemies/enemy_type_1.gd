extends Enemy

var cooldown: float

func init_enemy_stats() -> void:
	damage = 1.0
	health = 5.0
	move_speed = 100.0
	attack_speed = 1.0;
	
func _process(_delta: float) -> void:
	super._process(_delta)
	updateAnimation()


func handle_attack() -> bool:
	if(target == null):
		return false;
		
	var current_target = target
	
	if(self.global_position.distance_to(current_target.global_position) < 10000):
		await super.handle_attack()
		var playerHit : bool = false;
		var player_pos = current_target.global_position;
		var enemy_pos = global_position
		var hitboxAngle : float = atan2((player_pos.y - enemy_pos.y), (player_pos.x - enemy_pos.x));
		playerHit = await $Hitbox.attack(hitboxAngle);
		print(playerHit);
		return playerHit;
	return false;
	
func updateAnimation() -> void:
	if state == State.ATTACK:
		return;

	if facing_direction.x > 0:
		$AnimatedSprite2D.flip_h = false;
	elif facing_direction.x < 0:
		$AnimatedSprite2D.flip_h = true;

	if not $AnimatedSprite2D.is_playing() or $AnimatedSprite2D.animation != "float":
		$AnimatedSprite2D.play("float");
