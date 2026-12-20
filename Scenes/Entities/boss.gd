extends Enemy

var cooldown: float
var is_attacking: bool = false;
var intro_played: bool = false;
var stomp_range: float = 150.0;

signal bedroom_stoked()

@onready var projectile: EnemyProjectile = $EnemyProjectile

func init_enemy_stats() -> void:
	damage = 1.0
	health = 5.0
	move_speed = 0.0
	attack_speed = 2.0;

func _ready() -> void:
	super._ready()
	$AnimatedSprite2D.animation = "intro";
	$AnimatedSprite2D.frame = 0;
	$AnimatedSprite2D.stop();

func _process(_delta: float) -> void:
	super._process(_delta)
	if(target != null and not intro_played):
		play_intro()
	updateAnimation()
	
func handle_death() -> void:
	super.handle_death();
	bedroom_stoked.emit();



func play_intro() -> void:
	intro_played = true;
	is_attacking = true;
	$AnimatedSprite2D.play("intro");
	await $AnimatedSprite2D.animation_finished;
	is_attacking = false;


func handle_attack() -> bool:
	if(target == null or not intro_played or is_attacking):
		return false;
		
	var current_target = target
	
	is_attacking = true;
	await super.handle_attack()
	
	if(self.global_position.distance_to(current_target.global_position) < stomp_range):
		$AnimatedSprite2D.play("stomp_attack");
		var playerHit : bool = false;
		var player_pos = current_target.global_position;
		var enemy_pos = global_position
		var hitboxAngle : float = atan2((player_pos.y - enemy_pos.y), (player_pos.x - enemy_pos.x));
		playerHit = await $Hitbox.attack(hitboxAngle);
		print(playerHit);
		is_attacking = false;
		return playerHit;
	
	$AnimatedSprite2D.play("ranged_attack");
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
	#if(facing_direction == Vector2(1, 0)):
		#$AnimatedSprite2D.flip_h = false;
	#if(facing_direction == Vector2(-1, 0)):
		#$AnimatedSprite2D.flip_h = true;
