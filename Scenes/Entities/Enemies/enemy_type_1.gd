extends Enemy

var cooldown: float

func init_enemy_stats() -> void:
	damage = 1.0
	health = 5.0
	move_speed = 100.0
	attack_speed = 1.0;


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
