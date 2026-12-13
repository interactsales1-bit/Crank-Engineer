extends CharacterBody2D
@onready var text: RichTextLabel =  get_tree().get_first_node_in_group("text")
@onready var player_node: CharacterBody2D = get_parent().get_node("player")
var body_entered=false
var next=0
var space_pressed:bool
@onready var sprite: Sprite2D = $Sprite2D2
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer
@onready var audio2: AudioStreamPlayer = $AudioStreamPlayer2
@onready var audio3: AudioStreamPlayer = $AudioStreamPlayer3

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body==player_node:
		body_entered=true
		HurtBox.send("don't_move")
		sprite.show()
		text.typewrite("So you came?")
		audio.play()
		audio3.stop()
		audio2.stop()
func _input(event: InputEvent) -> void:
	if body_entered==true:
		if event.is_action_pressed("E"):
			space_pressed=true
			next+=1
			
			if next==1:
				text.typewrite("Now hurry up.")
				audio2.play()
				audio3.stop()
				audio.stop()
			if next==2:
				text.typewrite("Fix my crank.")
				audio3.play()
				audio.stop()
				audio2.stop()
			if next==3:
				get_tree().change_scene_to_file("res://scenes/win_menu.tscn")
func _ready() -> void:
	sprite.hide()
