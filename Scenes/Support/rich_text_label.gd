class_name PlayerUI
extends CanvasLayer

var max_health: float
var objectives: Array[Objective]

@onready var label: RichTextLabel = %HealthText
@onready var healthbar: ColorRect = %Healthbar_Front


func set_max_health(new_health: float) -> void:
	max_health = new_health
	print("set max health")


func update_health(new_health: float):
	label.text = "%d / %d" % [new_health, max_health]
	var max_size = $Items/PanelContainer.size.x
	if max_health != 0:
		healthbar.size.x = max_size * new_health / max_health

func add_objective(objective: Objective) -> void:
	print("Setting objective in player ui")
	


func remove_objective(title: String = "") -> void:
	print("Removing objective")


func remove_all_objectives() -> void:
	print("Removing all objectives")
	
