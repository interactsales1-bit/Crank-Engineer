extends TileMapLayer
@onready var player: CharacterBody2D = get_parent().get_node("player")
var open=false
@onready var timer: Timer = $Timer
@onready var color_rect: ColorRect = get_tree().get_first_node_in_group("sene")
func _ready() -> void:
	open=false
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body==player and open==true:
		color_rect.start()
		timer.start()
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("E"):
		open=true
		

func _on_timer_timeout() -> void:
	
	get_tree().change_scene_to_file("res://scenes/game_s.tscn")
