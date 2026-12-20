class_name Entity
extends CharacterBody2D

signal death(entity : Entity)
signal healthChanged(newHealth : float)
signal damageTaken(damage : float)

var move_direction: Vector2 = Vector2(0.0, 0.0);
var facing_direction : Vector2 = Vector2(0.0, 0.0);

enum State{
	IDLE,
	RUN,
	ATTACK,
	DEATH
}

@export var MAXHEALTH : float = 1.0;

var state: State;
var move_speed: float;
var damage: float;
var health : float;


 


func _init() -> void:
	state = State.IDLE
	move_speed = 0.0
	damage = 0.0
	_setHealth(MAXHEALTH);
	pass

func setState(s: State):
	if(state != State.ATTACK):
		state = s;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_init();
	$Hurtbox.damaged.connect(take_damage)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if(state == State.DEATH):
		return;
	_attack_process(_delta)
	
func _setHealth(amount : float) -> void:
	var newHealth : float = clampf(amount, 0, MAXHEALTH);
	healthChanged.emit(newHealth);
	health = newHealth;


func _physics_process(_delta: float) -> void:
	if(state == State.DEATH):
		return;
	move_and_slide()
	
func _attack_process(delta : float) -> void:
	pass


func take_damage(amount: float) -> void:
	if(state == State.DEATH):
		return;
	print("Taking damage")
	_setHealth(health - amount);
	damageTaken.emit(amount);
	if health <= 0:
		handle_death();


func handle_death() -> void:
	print("I DIED")
	$Hurtbox.monitorable = false
	setState(State.DEATH)
	death.emit(self)
