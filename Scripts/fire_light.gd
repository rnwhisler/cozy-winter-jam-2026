class_name FireLight
extends PointLight2D

var rng = RandomNumberGenerator.new();
var timePassed : float = 0;

@export var MINENERGY : float = 3.0;
@export var MAXENERGY : float = 4.0;

@export var MINSIZE : float = 1.0;
@export var MAXSIZE : float = 1.1;

@export var LOWERTIME : float = .3;
@export var UPPERTIME : float = .5;

var originalMINENERGY : float = MINENERGY;
var originalMAXENERGY : float = MAXENERGY;

var originalMINSIZE : float = MINSIZE;
var originalMAXSIZE : float = MAXSIZE;

var currentRandTime : float = rng.randf_range(LOWERTIME, UPPERTIME);








# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	originalMINENERGY = MINENERGY;
	originalMAXENERGY  = MAXENERGY;

	originalMINSIZE  = MINSIZE;
	originalMAXSIZE  = MAXSIZE;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timePassed += delta;
	if(timePassed >= currentRandTime):
		var randEnergy = rng.randf_range(MINENERGY, MAXENERGY);
		var randSize = MINSIZE + ((randEnergy - MINENERGY)*(MAXSIZE - MINSIZE))/(MAXENERGY - MINENERGY)
		energy = randEnergy;
		texture_scale = randSize;
		timePassed = 0;
		currentRandTime = rng.randf_range(LOWERTIME, UPPERTIME);
		

func reset() -> void:
	MINENERGY = originalMINENERGY;
	MAXENERGY = originalMAXENERGY;

	MINSIZE = originalMINSIZE;
	MAXSIZE = originalMAXSIZE;
	
func apply_decay(delta : float, rate : float) -> void:
	var decayFactor = exp(-rate * delta);

	MINENERGY = clamp(MINENERGY * decayFactor, originalMINENERGY * 0.01, originalMINENERGY);
	MAXENERGY = clamp(MAXENERGY * decayFactor, originalMAXENERGY * 0.01, originalMAXENERGY);

	MINSIZE = clamp(MINSIZE * decayFactor, originalMINSIZE * 0.01, originalMINSIZE);
	MAXSIZE = clamp(MAXSIZE * decayFactor, originalMAXSIZE * 0.01, originalMAXSIZE);
	
	
func reverse_decay(delta : float, rate : float) -> void:
	var decayFactor = exp(rate * delta);

	MINENERGY = clamp(MINENERGY * decayFactor, originalMINENERGY * 0.01, originalMINENERGY);
	MAXENERGY = clamp(MAXENERGY * decayFactor, originalMAXENERGY * 0.01, originalMAXENERGY);

	MINSIZE = clamp(MINSIZE * decayFactor, originalMINSIZE * 0.01, originalMINSIZE);
	MAXSIZE = clamp(MAXSIZE * decayFactor, originalMAXSIZE * 0.01, originalMAXSIZE);
