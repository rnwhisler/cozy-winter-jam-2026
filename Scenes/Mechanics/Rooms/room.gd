class_name Room
extends Area2D

signal room_cleared()

@export var room_bounds: Vector2 = Vector2(0,0)

var objectives: Array[Objective]
var objective_count: int = 0
var objectives_complete: int = 0

func _init(list: Array[Objective]) -> void:
	var rect: RectangleShape2D = RectangleShape2D.new()
	rect.set_size(room_bounds)
	$CollisionShape2D.shape = rect
	
	for objective in list:
		objectives.append(objective)
		objective_count += 1
		objective.GoalReached.connect(objective_complete)
	


func objective_complete(goal: int) -> void:
	print("Objective complete!")
	objectives_complete += 1
	if objectives_complete == objective_count:
		room_cleared.emit()
