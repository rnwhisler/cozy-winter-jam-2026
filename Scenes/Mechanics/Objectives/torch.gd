class_name Torch
extends Node2D

signal torch_lit()

@onready var light: FireLight = %Light
@onready var stick: Sprite2D = %TorchStick

var lit: bool = false


func set_lit(status: bool) -> void:
	lit = status
	
	if lit:
		stick.visible = false
	else:
		stick.visible = true
		set_brightness(0,0,0,0)
		torch_lit.emit()
		print("torch lit!")


func set_brightness(min_bright: float, max_bright: float, min_size: float, max_size: float) -> void:
	stick.MINENERGY = min_bright
	stick.MAXENERGY = max_bright
	stick.MINSIZE = min_size
	stick.MAXSIZE = max_size
