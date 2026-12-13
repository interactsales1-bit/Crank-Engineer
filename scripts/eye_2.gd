extends Sprite2D
func _ready() -> void:
	look_at(get_global_mouse_position())
