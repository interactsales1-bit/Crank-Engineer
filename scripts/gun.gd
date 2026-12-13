extends CharacterBody2D
const BULLET = preload("res://scenes/bullet.tscn")
@onready var nuzzle: Marker2D = $Marker2D
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer

func _process(delta):
	look_at(get_global_mouse_position())
	
	rotation_degrees = wrap(rotation_degrees, 0, 360)
	
	if rotation_degrees > 90 and rotation_degrees < 270:
		scale.y = -1
	else:
		scale.y = 1
	if rotation_degrees > 90 and rotation_degrees < 270 :
		pass
	else:
			pass
	if Input.is_action_just_pressed("fire"):
		audio.play()
		var bullet_instance = BULLET.instantiate()
		get_tree().root.add_child(bullet_instance)
		bullet_instance.global_position = nuzzle.global_position
		bullet_instance.rotation= rotation

	if rotation_degrees<=180:
		pass
	else:
		pass
