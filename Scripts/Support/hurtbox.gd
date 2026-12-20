class_name Hurtbox
extends Area2D

signal damaged(damage: float)


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	pass


func takeDamage(damage: float) -> void:
	damaged.emit(damage)
	print("I've been damaged")
