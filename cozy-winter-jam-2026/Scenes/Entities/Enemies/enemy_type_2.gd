extends Enemy

var attack_speed: float = 2.0
var cooldown: float

@onready var projectile: EnemyProjectile = $EnemyProjectile

func _ready() -> void:
	cooldown = attack_speed
	super()


func _physics_process(_delta: float) -> void:
	super(_delta)
	if state == State.ATTACK:
		#rotation = get_angle_to(target.position)
		
		if cooldown == attack_speed:
			attack()
		
		cooldown -= _delta
		if cooldown <= 0.0:
			cooldown = attack_speed


func attack() -> void:
	var new_projectile: EnemyProjectile = projectile.duplicate()
	add_child(new_projectile)
	new_projectile.fire(target, self)
