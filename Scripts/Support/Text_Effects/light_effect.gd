@tool
class_name LightEffect
extends RichTextEffect

var bbcode: String= "light"
@export var variance: float = clamp(0.0, 0.0, 1.0)
@export var frequency: float = 1.0
@export var alteration: float = 1.0

var start_index: int = -1
var end_index: int = 0

var current_intensity: float = 0.0
var time_at_last_update: float = 0.0

func _process_custom_fx(char_fx: CharFXTransform) -> bool:
	var min_b: float = 0.0
	var max_b: float = 0.8
	var b_range: float = max_b - min_b
	
	if (char_fx.range.x < start_index) or (start_index == -1):
		start_index = char_fx.range.x
	if (char_fx.range.x > end_index):
		end_index = char_fx.range.x
		
	var str_len: int = end_index - start_index
	var char_pos: float = (char_fx.range.x - start_index) / (1.0 * str_len)
	
	var blue_val: float
	if char_pos <= 0.5:
		blue_val = (b_range) * char_pos + min_b
	else:
		blue_val = max_b - ((b_range) * char_pos + min_b)
	
	if (char_fx.elapsed_time - time_at_last_update >= 1/frequency):
		var max_change: float = variance * b_range
		var new_intensity: float = current_intensity + randf_range(-(alteration/30.0) * max_change, (alteration/30.0) * max_change)
		current_intensity = clamp(new_intensity, -max_change, max_change)
			
		time_at_last_update = char_fx.elapsed_time
	
	
	
	
	char_fx.color = Color(1.0, 1.0, clamp((blue_val * 2) + current_intensity, 0.0, 1.0))
	
	return true
