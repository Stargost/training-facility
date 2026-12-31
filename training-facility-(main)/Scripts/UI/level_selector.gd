extends Control

@onready var n_set_one := $le_buttons/normal_set_one
@onready var n_set_two := $le_buttons/normal_set_two
@onready var h_set_one := $le_buttons/hard_set_one
@onready var h_set_two := $le_buttons/hard_set_two

@onready var button_selector_normal := $selector_normal
@onready var button_selector_hard := $selector_hard
@onready var button_tab_one := $tab_one
@onready var button_tab_two := $tab_two

# 0 = Normal page 1
# 1 = Normal page 2
# 2 = Hard page 1
# 3 = Hard page 2
var ui_depth: int = 0

func _ready() -> void:
	if GlobalBus.game_won_on_hard == true:
		button_selector_hard.disabled = false
		button_selector_hard.tooltip_text = ""

func _on_selector_normal_pressed() -> void:
	change_difficulty(0)

func _on_selector_hard_pressed() -> void:
	change_difficulty(1)

func _on_tab_one_pressed() -> void:
	change_page(1)

func _on_tab_two_pressed() -> void:
	change_page(2)

# Starts from 1
func change_page(to_which: int):
	if ui_depth <= 1:
		if to_which == 1: # Change to tab 1 of normal difficulty
			n_set_two.visible = false
			n_set_one.visible = true
			button_tab_one.disabled = true
			button_tab_two.disabled = false
			ui_depth = 0
		else: # Change to tab 2 of normal difficulty
			n_set_two.visible = true
			n_set_one.visible = false
			button_tab_one.disabled = false
			button_tab_two.disabled = true
			ui_depth = 1
	else:
		if to_which == 1: # Change to tab 1 of hard difficulty
			h_set_two.visible = false
			h_set_one.visible = true
			button_tab_one.disabled = true
			button_tab_two.disabled = false
			ui_depth = 2
		else: # Change to tab 2 of hard difficulty
			h_set_two.visible = true
			h_set_one.visible = false
			button_tab_one.disabled = false
			button_tab_two.disabled = true
			ui_depth = 3

# 0 = normal
# 1 = hard
func change_difficulty(to_what: int):
	if to_what == 0:
		if ui_depth == 2:
			h_set_one.visible = false
			n_set_one.visible = true
			ui_depth = 0
		else:
			h_set_two.visible = false
			n_set_two.visible = true
			ui_depth = 1
		button_selector_normal.disabled = true
		button_selector_hard.disabled = false
	else:
		if ui_depth == 0:
			n_set_one.visible = false
			h_set_one.visible = true
			ui_depth = 2
		else:
			h_set_two.visible = true
			n_set_two.visible = false
			ui_depth = 3
		button_selector_hard.disabled = true
		button_selector_normal.disabled = false

func _on_visibility_changed() -> void:
	await ready
	var level_txt = TranslationServer.translate("UI_LS2_LVL_TXT")
	var number_we_on: int = 1
	
	for i in n_set_one.get_children():
		i.text = level_txt + " " + str(number_we_on)
		number_we_on += 1
	for i in n_set_two.get_children():
		i.text = level_txt + " " + str(number_we_on)
		number_we_on += 1
	number_we_on = 1
	for i in h_set_one.get_children():
		i.text = level_txt + " " + str(number_we_on)
		number_we_on += 1
	for i in n_set_two.get_children():
		i.text = level_txt + " " + str(number_we_on)
		number_we_on += 1
