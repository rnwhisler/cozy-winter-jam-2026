class_name Objective
extends Node

signal goal_reached(objective: Objective, goal: int)

var title: String
var description: String
var goal: int
var progress: int = 0


func _init(_title: String, _description: String, _goal: int, _progress: int) -> void:
	set_title(_title)
	set_description(_description)
	set_goal(_goal)
	set_progress(_progress)


func set_title(_title: String) -> void:
	title = _title


func set_description(_description: String) -> void:
	description = _description


func set_goal(_goal: int) -> void:
	if _goal > 0:
		goal = _goal


func set_progress(_progress: int) -> void:
	if _progress >= 0:
		progress = _progress
	
	if progress >= goal:
		goal_reached.emit(self, goal)

func increment_progress(increment: int = 1) -> void:
	set_progress(progress + increment)
