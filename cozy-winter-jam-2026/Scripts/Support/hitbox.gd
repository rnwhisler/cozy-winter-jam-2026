class_name Hitbox 
extends Area2D

@export var damage: float = 1


func _ready() -> void:
	pass
	#area_entered.connect(areaEntered)

func attack(radians : float) -> bool:
	rotation = radians
	#show();
	var enemiesHit : Array = get_overlapping_areas();
	print(enemiesHit.size());
	var enemyHit : bool = enemiesHit.size() != 0;
	for a in enemiesHit:
		if a is Hurtbox:
			await a.takeDamage(damage); 
	#hide();

	return enemyHit

func _process(_delta: float) -> void:
	pass


func areaEntered(a: Area2D) -> void:
	if a is Hurtbox:
		a.takeDamage(damage) 
