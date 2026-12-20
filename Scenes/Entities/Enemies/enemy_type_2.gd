extends Enemy

var cooldown: float
var is_attacking: bool = false;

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
	
	is_attacking = true;
	if(facing_direction == Vector2(0, 1)):
		$AnimatedSprite2D.play("back_shoot");
	if(facing_direction == Vector2(0, -1)):
		$AnimatedSprite2D.play("front_shoot");
	if(facing_direction == Vector2(1, 0)):
		$AnimatedSprite2D.flip_h = false;
		$AnimatedSprite2D.play("side_shoot");
	if(facing_direction == Vector2(-1, 0)):
		$AnimatedSprite2D.flip_h = true;
		$AnimatedSprite2D.play("side_shoot");
	attack()
	await $AnimatedSprite2D.animation_finished;
	is_attacking = false;
	return true


func attack() -> void:
	var new_projectile: EnemyProjectile = projectile.duplicate()
	add_child(new_projectile)
	new_projectile.fire(target, self)
	
func updateAnimation() -> void:
	if(is_attacking):
		return;
	# IDLE
	if(state == State.IDLE and facing_direction == Vector2(0, 1)):
		if ($AnimatedSprite2D.animation != "walk_front" or not $AnimatedSprite2D.is_playing()):
			$AnimatedSprite2D.play("walk_front");
	if(state == State.IDLE and facing_direction == Vector2(0, -1)):
		if ($AnimatedSprite2D.animation != "walk_front" or not $AnimatedSprite2D.is_playing()):
			$AnimatedSprite2D.play("walk_front");
	if(state == State.IDLE and facing_direction == Vector2(1, 0)):
		$AnimatedSprite2D.flip_h = false;
		if ($AnimatedSprite2D.animation != "walk_front" or not $AnimatedSprite2D.is_playing()):
			$AnimatedSprite2D.play("walk_front");
	if(state == State.IDLE and facing_direction == Vector2(-1, 0)):
		$AnimatedSprite2D.flip_h = true;
		if ($AnimatedSprite2D.animation != "walk_front" or not $AnimatedSprite2D.is_playing()):
			$AnimatedSprite2D.play("walk_front");

	#WALK
	if(state == State.RUN and facing_direction == Vector2(0, 1)):
		if ($AnimatedSprite2D.animation != "walk_back" or not $AnimatedSprite2D.is_playing()):
			$AnimatedSprite2D.play("walk_back");
	if(state == State.RUN and facing_direction == Vector2(0, -1)):
		if ($AnimatedSprite2D.animation != "walk_front" or not $AnimatedSprite2D.is_playing()):
			$AnimatedSprite2D.play("walk_front");
	if(state == State.RUN and facing_direction == Vector2(1, 0)):
		$AnimatedSprite2D.flip_h = false;
		if ($AnimatedSprite2D.animation != "walk_side" or not $AnimatedSprite2D.is_playing()):
			$AnimatedSprite2D.play("walk_side");
	if(state == State.RUN and facing_direction == Vector2(-1, 0)):
		$AnimatedSprite2D.flip_h = true;
		if ($AnimatedSprite2D.animation != "walk_side" or not $AnimatedSprite2D.is_playing()):
			$AnimatedSprite2D.play("walk_side");
