class_name Follow2D
extends Camera2D

const SMOOTHING_SPEED: float = 16.0
const DEADZONE_MARGIN_HORIZONTAL: float = 0.08
const DEADZONE_MARGIN_VERTICAL: float = 0.08
const LOOK_AHEAD_DISTANCE: float = 128.0
const LOOK_AHEAD_SMOOTHING: float = 8.0

@export var follow_target: CharacterBody2D
@export var look_ahead_enabled: bool = false

var _current_offset: Vector2 = Vector2.ZERO


func _ready() -> void:
	if not follow_target:
		push_warning("Follow2D requires a follow_target.")
	process_callback = Camera2D.CAMERA2D_PROCESS_PHYSICS

	# camera position smoothing
	position_smoothing_enabled = false
	position_smoothing_speed = SMOOTHING_SPEED
	
	# camera position tracking deadzone
	drag_horizontal_enabled = false
	drag_vertical_enabled = false
	drag_left_margin = DEADZONE_MARGIN_HORIZONTAL
	drag_right_margin = DEADZONE_MARGIN_HORIZONTAL
	drag_top_margin = DEADZONE_MARGIN_VERTICAL
	drag_bottom_margin = DEADZONE_MARGIN_VERTICAL


func _physics_process(delta: float) -> void:
	if not follow_target:
		return

	# calculate look ahead offset
	var velocity := follow_target.velocity
	var desired := Vector2.ZERO
	if look_ahead_enabled and velocity.length() > 1.0:
		desired = velocity.normalized() * LOOK_AHEAD_DISTANCE
	_current_offset = _current_offset.lerp(desired, LOOK_AHEAD_SMOOTHING * delta)

	# move camera to track the follow target (with optional look ahead offset)
	global_position = follow_target.global_position + _current_offset
