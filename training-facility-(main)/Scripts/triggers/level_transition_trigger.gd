extends Area2D

## Level name must be string. Can be a number, a name, or both. "4", "especial", "construct_12", etc.
@export var level_name: String

## Used to check whether to go to the next level or throw the player back to the menu.
##
## Uses GlobalBus value "is_valid_run".
@export var check_validity: bool = false
## Point this to a full rect that will be used for fadeout.
@export var screen_tinter: ColorRect

var level_list

func _ready() -> void:
	if GlobalBus.level_list.is_empty():
		GlobalBus.scan_levels()
	level_list = GlobalBus.level_list

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if check_validity == true:
			if GlobalBus.is_valid_run == false:
				if screen_tinter == null:
					printerr("Value 'screen_tinter' is null. Skipping fadeout...")
					get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
				else:
					fadeout()
		if level_name not in level_list:
			printerr("Attempted to load a level that doesn't exist. Defaulting...")
			get_tree().change_scene_to_file(level_list["1"])
			return
		var pointer = level_list[level_name]
		SfxHandler.stop_sfx(true)
		get_tree().change_scene_to_file(pointer)

func fadeout():
	var target := screen_tinter.color
	target.a = 1
	
	var tweenager := create_tween()
	tweenager.tween_property(screen_tinter, "color", target, 2)
	await tweenager.finished
	
	GlobalBus.last_level = "null" # We use a string "null" instead of just null or an empty string
	# because of decisions made by past me. Bad decisions, decisions worse than the War on Terror.
	
	GlobalBus.save_savefile()
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
