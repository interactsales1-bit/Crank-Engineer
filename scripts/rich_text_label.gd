extends RichTextLabel
@onready var player_node: CharacterBody2D = get_parent().get_node("player")
const TIME_TO_DISPLAY_SECONDS: float = 1.2
func typewrite(dialogue):
	text = dialogue
	visible_ratio = 0.0
	var tween: Tween = create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property(
		self,
		"visible_ratio",
		1.0,
		TIME_TO_DISPLAY_SECONDS
		)
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("test"):
		typewrite("gyagvYWFYbweo")
