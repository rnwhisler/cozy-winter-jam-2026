class_name DialoguePlayer
extends Control

@export var charsPerSec = 7;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	playMsg("Skibidi toilet auramaxxing rizz"); # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _clearMsg() -> bool:
	%RichTextLabel.text = "";
	return true
	
func playerDone() -> bool:
	_clearMsg();
	hide();
	return true
	
func playMsg(text: String) -> bool:
	print("printing message")
	_clearMsg();
	show();
	
	for c in text:
		%RichTextLabel.text += c;
		await get_tree().create_timer(1.0 / charsPerSec).timeout;
	return true
