extends CharacterBody2D
@onready var player_node: CharacterBody2D = get_parent().get_node("player")
var body_entered:bool
var open:=true
var opening:=true
var collision_move:bool
var collision_moving:=false
@onready var collision_shape: CollisionShape2D =$CollisionShape2D
@onready var collision_shape2: CollisionShape2D = $CollisionShape2D2


var direction:=1
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body==player_node:
		body_entered=true
	else:
		body_entered=false
	
func _on_area_2d_body_exited(body: Node2D) -> void:
	pass
func g():
	if body_entered==true:
		$AnimatedSprite2D.play("default")
		collision_move=true
	else:
		collision_move=false
		$AnimatedSprite2D.play("reverse")
		h()
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("E"):
		if open==true and opening==true:
			g()
			opening=false
			
	if event.is_action_pressed("test"):
		print(collision_shape2.position.x)
		collision_shape2.position.x=12
		collision_shape.position.x=-12
func _process(delta):
	if open==true:
		if collision_move==true:
			collision_moving=true
			collision_shape2.position.x +=    delta 
			collision_shape.position.x +=   delta 
		if collision_move==false and collision_moving==true:
			collision_shape2.position.x=32
			collision_shape.position.x=-32
		if collision_shape2.position.x>32:
			collision_move=false
		if collision_shape2.position.x>-32:
			collision_move=false
func h():
	collision_shape2.position.x-=12
	collision_shape.position.x-=-12

func _on_area_2d_2_body_exited(body: Node2D) -> void:
	body_entered=false
	open = false
	$AnimatedSprite2D.play("reverse")
	$AnimatedSprite2D.play("closed")
	if open == false:
		collision_shape2.position.x=12
		collision_shape.position.x=-12
		
