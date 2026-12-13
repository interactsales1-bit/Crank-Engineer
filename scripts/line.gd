extends CharacterBody2D

const SPEED = 500

@onready var ray_cast_right=$ray_cast_right
@onready var ray_cast_left=$ray_cast_left

var loose := true

var direction = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if  ray_cast_right.is_colliding():
		direction= -1
		
	if  ray_cast_left.is_colliding():
		direction= 1
		
	
	position.x += direction * SPEED * delta
	if loose==false:
		if Input.is_action_just_pressed("ui_accept"):
			print("W")
	else:
		if Input.is_action_just_pressed("ui_accept"):
			print("L")

func _on_wrong_body_entered(body: Node2D) -> void:
	loose=true
func _on_right_body_entered(body: Node2D) -> void:
	loose=false
