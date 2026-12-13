extends TileMapLayer
@onready var timer: Timer = $Timer
@onready var player_node: CharacterBody2D = get_parent().get_node("player")
@onready var color_rect: ColorRect = get_tree().get_first_node_in_group("sene")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body==player_node:
		color_rect.start()
		timer.start()
	

func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/house.tscn")
