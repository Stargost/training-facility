extends Button

## This must be a valid filepath. Otherwise we will crash.
@export var level_to_go: String = ""

func _on_pressed() -> void:
	if self.visible:
		GlobalBus.is_valid_run = false
		get_tree().change_scene_to_file(level_to_go)
