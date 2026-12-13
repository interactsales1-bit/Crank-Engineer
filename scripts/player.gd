extends CharacterBody2D

@onready var hp_bar: ProgressBar = $CanvasLayer/HpBar
@onready var camera: Camera2D = get_tree().get_first_node_in_group("camera")
@onready var timer: Timer = $Timer
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var gun: CharacterBody2D = $gun
@onready var audio_walk: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var audio_hurt: AudioStreamPlayer = $AudioStreamPlayer

var movement:=true

var direction_y=1

var knockback: Vector2 = Vector2.ZERO
var knockback_timer:float = 0.0
const speed= 200
var health = 100

func _physics_process(delta):
	if velocity.y>0 and velocity.x>0:
		audio_walk.play()
	if knockback_timer> 0.0:
		velocity=knockback
		knockback_timer-= delta
		if knockback_timer<= 0.0:
			knockback= Vector2.ZERO
	else:
		player_movement(delta)
		
	move_and_slide()
func player_movement(delta):
	if velocity.x==0 and velocity.y==0:
		audio_walk.stop()
	else:
		audio_walk.play()
	if movement==true:
		
		if Input.is_action_pressed("right"):
			velocity.x = speed
			velocity.y = 0
			
		elif Input.is_action_pressed("left"):
			velocity.x = -speed
			velocity.y = 0
			
		elif Input.is_action_pressed("down"):
			velocity.y = speed
			velocity.x = 0
			direction_y = -1
			gun.z_index=0
			animated_sprite.play("walk_front")
			
		elif Input.is_action_pressed("up"):
			velocity.y = -speed
			velocity.x = 0
			direction_y = 1
			gun.z_index=-1
			animated_sprite.play("walk_back")
			
		else:
			velocity.x = 0
			velocity.y = 0
			
			if direction_y ==1:
				animated_sprite.play("idle_back")
				
			elif direction_y == -1:
				animated_sprite.play("idle_front")
				
	
	
		if direction_y==-1 and Input.is_action_pressed("left"):
			animated_sprite.play("walk_front")
			animated_sprite.flip_h=false
			
		elif direction_y==-1 and Input.is_action_pressed("right"):
			animated_sprite.play("walk_front")
			animated_sprite.flip_h=true
			
		if direction_y==1 and Input.is_action_pressed("left"):
			animated_sprite.play("walk_back")
			animated_sprite.flip_h=false
			
			
		elif direction_y==1 and Input.is_action_pressed("right"):
			animated_sprite.play("walk_back")
			animated_sprite.flip_h=true
			
			
	
	
func _ready():
	HurtBox.received.connect(player_die)
	direction_y=-1
	$AnimationPlayer.play("new_animation")
func player_die(message):
	if message == "player_die":
		audio_hurt.play()
		health-= 23
		print(health)
		camera.screen_shake(8,0.5)
		hp_bar.value = health
		$AnimationPlayer.play("hit_flash")
	if message== "don't_move":
		movement=false
		$AnimatedSprite2D.play("idle_back")
	if health <=0:
		timer.start()

func apply_knockback(direction:Vector2,force:float,knockback_duration:float):
	knockback= direction * force
	knockback_timer=knockback_duration



func _on_timer_timeout() -> void:
	get_tree().call_deferred("reload_current_scene")
