extends "res://Scenes/Entities/EntityClass.gd"

enum State{
	IDLE,
	RUN
}
var move_speed: float = 300.0
var move_direction: Vector2
var state: State = State.IDLE

func _ready() -> void:
	print("hi")


func _physics_process(delta: float) -> void:
	handle_movement()
	move_and_slide()


func handle_movement() -> void:
	move_direction.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
	move_direction.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
	set_velocity(move_direction.normalized() * move_speed)
