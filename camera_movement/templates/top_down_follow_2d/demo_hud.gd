extends DemoHudBase

@export var top_down: TopDown
@export var camera: Follow2D


func _get_bindings() -> Array:
	return [
		["MovementTypeOption", top_down, ["movement_type"]],
		["SmoothingToggle", camera, ["position_smoothing_enabled"]],
		["DeadzoneToggle", camera, ["drag_horizontal_enabled", "drag_vertical_enabled"]],
		["LookAheadToggle", camera, ["look_ahead_enabled"]],
	]
