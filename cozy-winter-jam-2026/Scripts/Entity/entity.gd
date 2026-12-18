class_name Entity
extends CharacterBody2D

enum State{
	IDLE,
	RUN,
	ATTACK
}

var state: State = State.IDLE
var move_speed: float = 300.0


func _init() -> void:
	_initCollisionShape()


func _initCollisionShape() -> void:
	pass


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _physics_process(_delta: float) -> void:
	move_and_slide()
