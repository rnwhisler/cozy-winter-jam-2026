class_name EnemyProjectile
extends Area2D

var bullet_speed: float = 500.0
var rot_speed: float = 2 * PI

var active: bool = false
var target: Player
var direction: Vector2
var variance_max: float = PI/30 # the maximum variance in direction when projectile is shot at player

var lifespan: float = 20.0 #automatically is freed if active for > 20 seconds


func _ready() -> void:
	visible = false
	$VisibleOnScreenNotifier2D.screen_exited.connect(screen_exited)
	#area_entered.connect(interacted_with_environment)


func _process(_delta: float) -> void:
	if active:
		position += direction * bullet_speed * _delta
		rotation += rot_speed * _delta
		if $Hitbox.attack(0.0):
			queue_free()
		
		lifespan -= _delta
		if lifespan <= 0:
			print("dead bullet")
			queue_free()


func set_target(player: Player, enemy: Enemy) -> void:
	target = player
	global_position = enemy.position
	direction = (player.position - enemy.position).normalized()
	
	direction = direction.rotated(randf_range(-variance_max, variance_max))
	


func fire(player: Player, enemy: Enemy) -> void:
	set_target(player, enemy)
	visible = true
	active = true


func screen_exited() -> void:
	queue_free()


func interacted_with_environment() -> void:
	direction = Vector2(0, 0)
	rot_speed = 0
	$Hitbox.queue_free()
