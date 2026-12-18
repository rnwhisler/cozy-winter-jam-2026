class_name PlayerUI
extends CanvasLayer

@onready var label: RichTextLabel = %RichTextLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.bbcode_enabled = true


func updateHealth(old_health: float, new_health: float):
	label.text = "Health: [color=green]%f[/color]" % new_health
	print("updating health")
