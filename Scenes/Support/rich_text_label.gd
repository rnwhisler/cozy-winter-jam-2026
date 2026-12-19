class_name PlayerUI
extends CanvasLayer

var max_health: float
@onready var label: RichTextLabel = %HealthText
@onready var healthbar: ColorRect = %Healthbar_Front


func set_max_health(new_health: float) -> void:
	max_health = new_health
	print("set max health")


func update_health(new_health: float):
	label.text = "%d / %d" % [new_health, max_health]
	healthbar.size.x = ($Items/PanelContainer.size.x) * new_health/max_health
