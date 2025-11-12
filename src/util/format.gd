class_name Format extends Object


static func change_ui_size(ui: Control, container: Control, adjustment: Vector2) -> void:
	ui.custom_minimum_size += adjustment
	container.update_minimum_size()
	container.pivot_offset += adjustment / 2


# 368 -> 6:08 or 06:08
static func minutes_seconds(time_in_seconds: int, leading_zero: bool = false) -> String:
	var output: String = ""

	var seconds: int = time_in_seconds % 60
	@warning_ignore("integer_division") # 100 / 60 = 1
	var minutes: int = time_in_seconds / 60

	if leading_zero and minutes < 10: # Add a zero so the output looks like 01:04 instead of 1:04
		output += "0"
	output += str(minutes) + ":"
	if seconds < 10:
		output += "0"
	output += str(seconds)
	
	return output


# 3672 -> 1:01:12 or 01:01:12
static func hours_minutes_seconds(time_in_seconds: int, leading_zero: bool = false) -> String:
	var output: String = ""

	var seconds: int = time_in_seconds % 60
	var minutes: int = time_in_seconds % 3600 % 60
	@warning_ignore("integer_division") # 100 / 60 = 1
	var hours: int = time_in_seconds / 3600

	if leading_zero and hours < 10: # Add a zero so the output looks like 01:04:28 instead of 1:04:28
		output += "0"
	output += str(hours) + ":"
	if minutes < 10:
		output += "0"
	output += str(minutes) + ":"
	if seconds < 10:
		output += "0"
	output += str(seconds)
	
	return output
