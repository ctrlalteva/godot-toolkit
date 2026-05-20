class_name LabeledToggle
extends HBoxContainer

signal toggled(state: bool)

@export var label_text: String = ""
@export var initial_state: bool = false

@onready var label: Label = %Label
@onready var checkbox: CheckBox = %CheckBox


func _ready() -> void:
	label.text = label_text
	checkbox.button_pressed = initial_state
	checkbox.toggled.connect(_on_checkbox_toggled)


func set_state(state: bool) -> void:
	if checkbox:
		checkbox.button_pressed = state


func _on_checkbox_toggled(state: bool) -> void:
	toggled.emit(state)
