extends CharacterBody2D
@onready var player_node: CharacterBody2D = get_parent().get_node("player")
@onready var sprite: Sprite2D = $Sprite2D
@onready var raycast: RayCast2D = $RayCast2D
@onready var hurtbox: Area2D = get_tree().get_first_node_in_group("hurtbox")

var health=100

var speed:float = 180.0

var should_chase:bool= false
func _physics_process(delta: float) -> void:
	if should_chase:
		var direction= (player_node.global_position-global_position).normalized()
		velocity= lerp(velocity,direction*speed,0.5*delta)
		move_and_slide()
		if direction.x > 0:
			sprite.flip_h = false
		elif direction.x < 0:
			sprite.flip_h = true
	#{
	if player_node:
		raycast.target_position = raycast.to_local(player_node.global_position)
	#}
	if  raycast.is_colliding() and raycast.get_collider() == player_node:
		should_chase=true
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body== player_node :
		HurtBox.send("player_die")
		var knockback_direction=(body.global_position-global_position).normalized()
		body.apply_knockback(knockback_direction,150.0, 0.12)
func _on_enter_area_body_entered(body: Node2D) -> void:
	pass


func _on_exit_area_body_exited(body: Node2D) -> void:
	pass



func _ready():
	HurtBox.received.connect(die)
	
func die(message):
	if message == "die":
		$AnimationPlayer.play("hit_flash")
		should_chase=true
		health-=20
	if health<=0:
		$AnimationPlayer.play("hit_flash")
		queue_free()
func hit():
	$AnimationPlayer.play("hit_flash")
	should_chase=true
	health-=20
	if health<=0:
		$AnimationPlayer.play("hit_flash")
		queue_free()
