class_name Enemy extends Entity

func _init() -> void:
	init_enemy_stats()


func init_enemy_stats() -> void:
	damage = 1.0
	health = 5.0


func _ready() -> void:
	super()
