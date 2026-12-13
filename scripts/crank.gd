extends CharacterBody2D
const SPEED = 6
var loose := true
@onready var color: Sprite2D = $"../color"
@onready var timer: Timer = $"../Timer"

var rotating:bool
func _process(delta):
	rotation += SPEED * delta
	if loose==false:
		if Input.is_action_just_pressed("ui_accept"):
			print("W")
			HurtBox.send("win")
			color.modulate=Color.GREEN
			rotating=false
			timer.start()
	else:
		if Input.is_action_just_pressed("ui_accept"):
			print("L")
			HurtBox.send("loose")
			color.modulate=Color.RED
func _on_wrong_body_entered(body: Node2D) -> void:
	loose=true


func _on_right_body_entered(body: Node2D) -> void:
	loose=false
	
