class_name TopDown
extends CharacterBody2D

enum MovementType {SIMPLE, ROTATIONAL}

@export var movement_type: MovementType = MovementType.SIMPLE
@export var movement_speed: float = 500.0
@export var rotation_speed: float = 1.5

func _get_input_simple() -> Vector2:
	# assumes x is forward/backward movement and y is left/right movement
	return Input.get_vector("top_down_move_left", "top_down_move_right", "top_down_move_up", "top_down_move_down")
	
func _get_input_rotational() -> Vector2:
	var rotation_input = Input.get_axis("top_down_move_left", "top_down_move_right")
	var movement_input = Input.get_axis("top_down_move_down", "top_down_move_up")
	# assumes x is forward/backward movement and y is left/right rotation
	return Vector2(movement_input, rotation_input)

func _physics_process(delta: float) -> void:
	match movement_type:
		MovementType.SIMPLE:
			var intent = _get_input_simple()
			velocity = intent * movement_speed
		MovementType.ROTATIONAL:
			var intent = _get_input_rotational()
			velocity = transform.x * intent.x * movement_speed
			rotation += intent.y * rotation_speed * delta
	move_and_slide()
