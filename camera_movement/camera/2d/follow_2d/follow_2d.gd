class_name Follow2D
extends Camera2D

const SMOOTHING_SPEED: float = 8.0
const DEADZONE_MARGIN_HORIZONTAL: float = 0.05
const DEADZONE_MARGIN_VERTICAL: float = 0.05

@export var follow_target: Node2D

func _ready() -> void:
	if not follow_target:
		push_warning("Follow2D requires a follow_target.")
	process_callback = Camera2D.CAMERA2D_PROCESS_PHYSICS
	position_smoothing_enabled = true
	position_smoothing_speed = SMOOTHING_SPEED
	drag_horizontal_enabled = true
	drag_vertical_enabled = true
	drag_left_margin = DEADZONE_MARGIN_HORIZONTAL
	drag_right_margin = DEADZONE_MARGIN_HORIZONTAL
	drag_top_margin = DEADZONE_MARGIN_VERTICAL
	drag_bottom_margin = DEADZONE_MARGIN_VERTICAL

func _physics_process(_delta: float) -> void:
	if not follow_target:
		return
	global_position = follow_target.global_position
