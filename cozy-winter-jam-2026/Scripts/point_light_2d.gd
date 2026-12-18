extends PointLight2D

var rng = RandomNumberGenerator.new();
var timePassed : float = 0;

const MINENERGY : float = 3.0;
const MAXENERGY : float = 4.0;

const MINSIZE : float = 1.0;
const MAXSIZE : float = 1.1;

const LOWERTIME : float = .3;
const UPPERTIME : float = .5;

var currentRandTime : float = rng.randf_range(LOWERTIME, UPPERTIME);








# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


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
		
	
	
	
