class_name PlayerUI
extends CanvasLayer

var max_health: float
var objectives: Array[Objective] = []

@onready var label: RichTextLabel = %HealthText
@onready var healthbar: ColorRect = %Healthbar_Front

const BLANK_OBJ_COLOR: Color = Color(1.0, 1.0, 1.0, 0.05)
const DEFAULT_OBJ_TEXT: String = " [b]Objective:[/b] None"
const ACTIVE_OBJ_COLOR: Color = Color(0.6, 0.3, 0.0, 0.6)
const CMPLT_OBJ_COLOR: Color = Color(0.1, 0.7, 0.0, 0.6)


func set_max_health(new_health: float) -> void:
	max_health = new_health
	print("set max health")


func update_health(new_health: float):
	label.text = "%d / %d" % [new_health, max_health]
	var max_size = %Healthbar.size.x
	if max_health != 0:
		var health_ratio: float = new_health / max_health
		healthbar.size.x = max_size * health_ratio
		healthbar.color = Color((1-health_ratio), health_ratio, 0.0)


func add_objective(objective: Objective) -> void:
	if objectives.size() >= 2:
		print("ERROR: already 2 objectives")
		return
	
	if objectives.size() == 0:
		print("First objective")
		%Obj1Back.color = ACTIVE_OBJ_COLOR
		%Obj1Text.text = " [b]Objective:[/b] %s" %objective.title
	
	elif objectives.size() == 1:
		print("Second objective")
		%Obj2Back.color = ACTIVE_OBJ_COLOR
		%Obj2Text.text = " [b]Objective:[/b] %s" %objective.title
		
	objectives.append(objective)
	
	


func complete_objective(objective: Objective) -> void:
	var index: int = objectives.find(objective)
	if index == -1:
		return
	
	if index == 0:
		print("Completed first objective")
		%Obj1Back.color = CMPLT_OBJ_COLOR
		%Obj1Strike.visible = true
	
	else:
		print("Completed second objective")
		%Obj2Back.color = CMPLT_OBJ_COLOR
		%Obj2Strike.visible = true
	


func remove_all_objectives() -> void:
	print("Removing all objectives")
	objectives.clear()
	
	%Obj1Back.color = BLANK_OBJ_COLOR
	%Obj2Back.color = BLANK_OBJ_COLOR
	%Obj1Strike.visible = false
	
	
	%Obj1Text.text = DEFAULT_OBJ_TEXT
	%Obj2Text.text = DEFAULT_OBJ_TEXT
	%Obj2Strike.visible = false
	
	
