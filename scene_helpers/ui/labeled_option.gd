class_name LabeledOption
extends HBoxContainer

signal item_selected(index: int)

@export var label_text: String = ""
@export var initial_index: int = 0
@export var options: PackedStringArray

@onready var label: Label = %Label
@onready var option_button: OptionButton = %OptionButton


func _ready() -> void:
	label.text = label_text
	for option_text in options:
		option_button.add_item(option_text)
	option_button.selected = initial_index
	option_button.item_selected.connect(_on_option_selected)


func set_index(index: int) -> void:
	if option_button:
		option_button.selected = index


func _on_option_selected(index: int) -> void:
	item_selected.emit(index)
