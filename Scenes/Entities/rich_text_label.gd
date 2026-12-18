extends RichTextLabel

var player: Entity;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bbcode_enabled = true

	player = get_parent().get_parent() as Entity
	if(player):
		player.healthChanged.connect(updateHealth);
		updateHealth(player.health, player.health)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func updateHealth(oldHealth : float, newHealth : float):
	text = "Health: [color=green]%f[/color]" % newHealth;
