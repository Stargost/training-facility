extends Button

## The position in the grid.
##
## Reference parent node for more info.
@export var position_on_grid: Vector2i = Vector2i(0, 0)

## The image to be displayed.
##
## Must be a project filepath ("res://Sprites/LOREM_IPSUM")
##
## Minimum dimensions will be set for this.
@export var image_to_display: String = "res://Sprites/block_Basic.png"

## The text that will be displayed
@export var text_to_display: String = ""

func _ready():
	if text_to_display != "":
		text = text_to_display
	var icon_to_display = load(image_to_display)
	icon = icon_to_display
