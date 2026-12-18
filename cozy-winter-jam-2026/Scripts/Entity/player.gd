extends Entity

var move_direction: Vector2


func _ready() -> void:
	pass


func _physics_process(_delta: float) -> void:
	handle_movement()
	super(_delta)


func handle_movement() -> void:
	move_direction.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
	move_direction.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
	set_velocity(move_direction.normalized() * move_speed)
