extends RichTextLabel

var player: Player;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bbcode_enabled = true
	print("richtextlabel")

	player = get_parent().get_parent()
	if player:
		player.healthChanged.connect(updateHealth)
		updateHealth(player.health, player.health)


func updateHealth(oldHealth : float, newHealth : float):
	text = "Health: [color=green]%f[/color]" % newHealth
	print("updating ui")
