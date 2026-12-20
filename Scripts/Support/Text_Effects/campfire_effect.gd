@tool
class_name CampfireEffect
extends RichTextEffect

var bbcode: String= "campfire"
@export var width: float = 9
@export var frequency: float = 1.0

func _process_custom_fx(char_fx: CharFXTransform) -> bool:
	var red: Color = Color(0.8, 0.2, 0.0)
	var orange: Color = Color(0.8, 0.6, 0.0)
	
	var char_g: float = wrapf((char_fx.range.x / width) + (char_fx.elapsed_time * frequency), 0.2, 1.0)
	
	char_g = char_g if char_g <= 0.6 else 1.2 - char_g
	
	char_fx.color = Color(0.8, char_g, 0.0)
	
	return true
