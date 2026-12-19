extends Node
var respawnPoints : Array
var currentRespawn : Vector2
var progress : int = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	#$RespawnPoint.onEntered.connect(respawnPointEntered);

	respawnPoints = get_tree().get_nodes_in_group("PlayerRespawn")
	var startRespawn : Node2D;
	if respawnPoints.size() >= 1:
		for element in respawnPoints:
			if(element.respawnID.to_lower() == "start"):
				startRespawn = element;
		startRespawn.onEntered.connect(respawnPointEntered)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func respawnPointEntered(respawnPoint):
	if(respawnPoint.order == -1):
		currentRespawn = respawnPoint.position;
	if(respawnPoint.order < progress):
		return;
	if(respawnPoint.order >= progress):
		currentRespawn = respawnPoint.position;
		progress = respawnPoint.order
	print(progress);
	
	
