class_name DemoHudBase
extends Control


func _get_bindings() -> Array:
	return []


func _ready() -> void:
	for binding in _get_bindings():
		_bind(binding[0], binding[1], binding[2])


func _bind(widget_name: StringName, target: Node, properties: Array) -> void:
	if not target:
		push_warning("DemoHud: target is null for widget '%s'" % widget_name)
		return
	var widget := get_node_or_null(NodePath("%" + str(widget_name)))
	if not widget:
		push_warning("DemoHud: widget '%s' not found" % widget_name)
		return
	if properties.is_empty():
		push_warning("DemoHud: properties list is empty for widget '%s'" % widget_name)
		return
	var initial_value: Variant = target.get(properties[0])
	if widget is LabeledToggle:
		widget.set_state(initial_value)
		widget.toggled.connect(_apply_value.bind(target, properties))
	elif widget is LabeledOption:
		widget.set_index(initial_value)
		widget.item_selected.connect(_apply_value.bind(target, properties))
	else:
		push_warning("DemoHud: unsupported widget type for '%s'" % widget_name)


func _apply_value(value: Variant, target: Node, properties: Array) -> void:
	for prop in properties:
		target.set(prop, value)
