class_name Entity
extends CharacterBody2D

signal death()

enum State{
	IDLE,
	RUN,
	ATTACK
}

var state: State = State.IDLE
var move_speed: float = 0.0
var damage: float = 0.0
var health: float = 1.0


func _init() -> void:
	pass


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Hurtbox.damaged.connect(take_damage)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if(state == State.IDLE):
		$AnimatedSprite2D.play("idle_front");
	_attack_process(_delta)


func _physics_process(_delta: float) -> void:
	move_and_slide()
	
func _attack_process(delta : float) -> void:
	pass


func take_damage(amount: float) -> void:
	print("Taking damage")
	health -= amount
	if health <= 0:
		handle_death()


func handle_death() -> void:
	print("I DIED")
	death.emit()
