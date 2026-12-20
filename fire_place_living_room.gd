extends Enemy

signal livingRoom_stoked()

const SPEED = 0
const JUMP_VELOCITY = -400.0

# The smaller this value is the slower the decay should be between 0 and 1
@export var rateOfDecay : float = .2;
@export var graceTime : float = 0;
var timePassed : float = 0;

func _ready() -> void:
	super._ready()
	timePassed = 0;


func init_enemy_stats() -> void:
	damage = 0.0
	health = MAXHEALTH
	move_speed = 0.0
	attack_speed = 0.0;
	state = State.IDLE;
	
	
func _process(_delta: float) -> void:
	$AnimatedSprite2D.play("default");
	if(timePassed <= 0):
		decay(_delta);
	timePassed = clampf(timePassed - _delta, 0, graceTime);
	
func decay(_delta : float):
	var fireLight = $FireLight
	fireLight.apply_decay(_delta, rateOfDecay)

func take_damage(amount: float) -> void:
	timePassed = graceTime;
	$FireLight.reset()
	livingRoom_stoked.emit()
