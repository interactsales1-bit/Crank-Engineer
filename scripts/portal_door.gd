extends TileMapLayer
@onready var portal: TileMapLayer = $"../Portal"


@onready var player_node: CharacterBody2D = get_parent().get_node("player")

func _ready() -> void:
	HurtBox.received.connect(door)
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body==player_node:
		HurtBox.send("open_door")
		print("hello")
		
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("E"):
		pass


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body==player_node:
		HurtBox.send("closed_door2")
		print("hello")
		
func door(massege):
	if massege=="closed_door":
		portal.position=Vector2(395,10)
		queue_free()
		
		
		
