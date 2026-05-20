@tool
class_name ReferenceGrid2D
extends Node2D

const LINE_COLOR: Color = Color(0.7, 0.7, 0.7, 0.6)
const LINE_WIDTH: float = 1.0
const AXIS_X_COLOR: Color = Color(0.9, 0.3, 0.3, 0.9)
const AXIS_Y_COLOR: Color = Color(0.3, 0.9, 0.3, 0.9)
const AXIS_WIDTH: float = 2.0
const ORIGIN_MARKER_RADIUS: float = 4.0
const ORIGIN_MARKER_COLOR: Color = Color(1.0, 1.0, 1.0, 1.0)

@export var cell_size: float = 64.0:
	set(value):
		cell_size = max(value, 1.0)
		queue_redraw()

@export var half_extent: float = 1000.0:
	set(value):
		half_extent = max(value, 0.0)
		queue_redraw()

@export var show_axes: bool = true:
	set(value):
		show_axes = value
		queue_redraw()

@export var show_origin_marker: bool = true:
	set(value):
		show_origin_marker = value
		queue_redraw()

func _draw() -> void:
	if cell_size <= 0.0 or half_extent <= 0.0:
		return

	var line_count: int = int(half_extent / cell_size)

	for i in range(-line_count, line_count + 1):
		var pos: float = i * cell_size
		var v_from := Vector2(pos, -half_extent)
		var v_to := Vector2(pos, half_extent)
		var h_from := Vector2(-half_extent, pos)
		var h_to := Vector2(half_extent, pos)

		if show_axes and i == 0:
			draw_line(v_from, v_to, AXIS_Y_COLOR, AXIS_WIDTH)
			draw_line(h_from, h_to, AXIS_X_COLOR, AXIS_WIDTH)
		else:
			draw_line(v_from, v_to, LINE_COLOR, LINE_WIDTH)
			draw_line(h_from, h_to, LINE_COLOR, LINE_WIDTH)

	if show_origin_marker:
		draw_circle(Vector2.ZERO, ORIGIN_MARKER_RADIUS, ORIGIN_MARKER_COLOR)
