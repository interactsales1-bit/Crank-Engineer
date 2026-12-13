extends CanvasLayer

@onready var cursor: CanvasLayer = $"../Cursor"


func _ready() -> void:
	visible = false
	get_tree().paused = false
	process_mode = Node.PROCESS_MODE_ALWAYS

func _on_button_pressed() -> void:
	visible = false
	get_tree().paused = false
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Esc"):
		get_tree().paused
		cursor.visible=false
		if get_tree().paused:
			visible = false
			get_tree().paused = false
			
		else:
			visible = true
			get_tree().paused = true
		


func _on_quit_button_pressed() -> void:
	get_tree().quit()
