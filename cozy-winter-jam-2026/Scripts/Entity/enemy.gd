class_name Enemy extends Entity

var target: Player


func _init() -> void:
	init_enemy_stats()


func init_enemy_stats() -> void:
	damage = 1.0
	health = 5.0
	
func despawn() -> void:
	queue_free()
	
func handle_death() -> void:
	super.handle_death()
	print("EnemyDying")
	despawn()


func _ready() -> void:
	super()

func _process(_delta: float) -> void:
	var hurtboxes: Array = %DetectionArea.get_overlapping_areas()
	
	if hurtboxes.size() > 0:
		target = hurtboxes[0].get_parent()
		state = State.ATTACK
		
	else:
		state = State.IDLE
		target = null
