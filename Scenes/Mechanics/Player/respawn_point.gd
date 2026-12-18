class_name RespawnPoint
extends Node2D

var hasEntered : bool = false;

@export
var order : int = -1;

@export var respawnID : String;

signal onEntered(respawnPoint: Node2D);


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Area2D.body_entered.connect(onEnter);
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

func onEnter(body: Node2D) -> void:
	print("entered area")
	hasEntered = true;
	onEntered.emit(self);
