extends CharacterBody2D
@onready var text: RichTextLabel =  get_tree().get_first_node_in_group("text")
@onready var player_node: CharacterBody2D = get_parent().get_node("player")
var body_entered=false
var next=0
var space_pressed:bool
@onready var timer: Timer = $Timer
@onready var sprite: Sprite2D = $Sprite2D2
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer
@onready var audio2: AudioStreamPlayer = $AudioStreamPlayer2
@onready var audio3: AudioStreamPlayer = $AudioStreamPlayer3
@onready var audio4: AudioStreamPlayer = $AudioStreamPlayer4


@onready var color_rect: ColorRect = get_tree().get_first_node_in_group("sene")
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body==player_node:
		text.typewrite("I am the witch of cranks.")
		HurtBox.send("don't_move")
		body_entered=true
		sprite.show()
		audio.play()
		audio2.stop()
		audio3.stop()
		audio4.stop()
func _input(event: InputEvent) -> void:
	if body_entered==true:
		if event.is_action_pressed("E"):
			space_pressed=true
			next+=1
			
			if next==1:
				text.typewrite("FEAR ME!")
				audio2.play()
				audio.stop()
				audio3.stop()
				audio4.stop()
			if next==2:
				text.typewrite("Deafeat me using crank.")
				audio3.play()
				audio2.stop()
				audio.stop()
				audio4.stop()
			if next==3:
				text.typewrite("If the crank lands..")
				audio.play()
				audio2.stop()
				audio3.stop()
				audio4.stop()
			if next==4:
				text.typewrite("on 11, I take damage.")
				audio4.play()
				audio2.stop()
				audio3.stop()
				audio.stop()
			if next==5:
				text.typewrite("If the crank lands..")
				audio3.play()
				audio2.stop()
				audio.stop()
				audio4.stop()
			if next==6:
				text.typewrite("on any other number..")
				audio2.play()
				audio.stop()
				audio3.stop()
				audio4.stop()
			if next==7:
				text.typewrite("you take damage.")
				audio4.play()
				audio2.stop()
				audio3.stop()
				audio.stop()
			if next==8:
				text.typewrite("Let's begin!")
				audio.play()
				audio2.stop()
				audio3.stop()
				audio4.stop()
				audio.pitch_scale=0.5
				audio.volume_db=1
			if next==9:
				color_rect.start()
				timer.start()
				
	else:
		space_pressed=false
	if space_pressed==true:
		print(next)


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/boss.tscn")
func _ready() -> void:
	sprite.hide()
