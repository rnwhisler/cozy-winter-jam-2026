extends Enemy

var cooldown: float

@onready var projectile: EnemyProjectile = $EnemyProjectile

func init_enemy_stats() -> void:
	damage = 1.0
	health = 5.0
	move_speed = 50.0
	attack_speed = 2.0;

func handle_attack() -> bool:
	super()
	if target == null:
		return false
		
	attack()
	return true


func attack() -> void:
	var new_projectile: EnemyProjectile = projectile.duplicate()
	add_child(new_projectile)
	new_projectile.fire(target, self)
