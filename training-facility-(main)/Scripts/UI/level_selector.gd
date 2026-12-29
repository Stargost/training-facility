extends Control

@onready var n_set_one := $le_buttons/normal_set_one
@onready var n_set_two := $le_buttons/normal_set_two
@onready var h_set_one := $le_buttons/hard_set_one
@onready var h_set_two := $le_buttons/hard_set_two

# 0 = Normal page 1
# 1 = Normal page 2
# 2 = Hard page 1
# 3 = Hard page 2
var ui_depth: int = 0

func _on_selector_normal_toggled(toggled_on: bool) -> void:
	pass # Replace with function body.

func _on_selector_hard_toggled(toggled_on: bool) -> void:
	pass # Replace with function body.

func _on_tab_one_toggled(toggled_on: bool) -> void:
	pass # Replace with function body.

func _on_tab_two_toggled(toggled_on: bool) -> void:
	pass # Replace with function body.
