class_name Room
extends Area2D

signal room_cleared(room: Room)

@export var room_bounds: Vector2 = Vector2(0,0)

var objectives: Array[Objective] = []
var objective_count: int = 0
var objectives_complete: int = 0

func _init(list: Array[Objective]) -> void:
	for objective: Objective in list:
		objectives.append(objective)
		objective_count += 1
		objective.goal_reached.connect(objective_complete)

func _ready() -> void:
	var rect: RectangleShape2D = RectangleShape2D.new()
	rect.set_size(room_bounds)
	$CollisionShape2D.shape = rect


func init_objective(objective: Objective) -> void:
	objectives.append(objective)
	objective_count += 1
	objective.goal_reached.connect(objective_complete)


func objective_complete(objective: Objective, goal: int) -> void:
	print("Objective complete!")
		
	objectives_complete += 1
	if objectives_complete == objective_count:
		room_cleared.emit(self)


func update_size(new_size: Vector2) -> void:
	print("Size updated!")
	var shape: RectangleShape2D = RectangleShape2D.new()
	shape.size = new_size
