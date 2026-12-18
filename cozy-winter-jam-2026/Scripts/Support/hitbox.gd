class_name Hitbox 
extends Area2D

@export var damage: float = 1


func _ready() -> void:
	self.area_entered.connect(areaEntered)


func _process(_delta: float) -> void:
	pass


func areaEntered(a: Area2D) -> void:
	if a is Hurtbox:
		a.takeDamage(damage) 
