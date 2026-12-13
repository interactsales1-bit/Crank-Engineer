extends CharacterBody2D
@onready var hp_bar: ProgressBar = $HpBar
@onready var timer: Timer = $Timer
@onready var timer2: Timer = $Timer2
@onready var timer_3: Timer = $Timer3
@onready var timer4: Timer = $Timer4

@onready var color_rect: ColorRect = get_tree().get_first_node_in_group("sene")
var health =500
func _ready() -> void:
	HurtBox.received.connect(boss)
	$AnimatedSprite2D.play("idle")
func boss(message):
	if message =="loose":
		print(health)
		$AnimatedSprite2D.play("happy")
		timer.start()
		
	if message =="win":
		$AnimatedSprite2D.play("damage")
		timer2.start()
		health-=200
		print(health)
		hp_bar.value-=200
	if health<1:
		print("dead")
		$AnimatedSprite2D.play("dead")
		timer4.start()
		color_rect.start()
func _on_timer_timeout() -> void:
	if health<1:
		$AnimatedSprite2D.play("killed")
	else:
		$AnimatedSprite2D.play("idle")

func _on_timer_2_timeout() -> void:
	if health<1:
		$AnimatedSprite2D.play("killed")
	else:
		$AnimatedSprite2D.play("idle")


func _on_timer_3_timeout() -> void:
	$AnimatedSprite2D.play("killed")


func _on_timer_4_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/game_s_2.tscn")
