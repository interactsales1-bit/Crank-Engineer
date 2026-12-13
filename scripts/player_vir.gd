extends CharacterBody2D
var health=100
@onready var hp_bar: ProgressBar = $HpBar

func _ready() -> void:
	HurtBox.received.connect(boss)
	
func boss(message):
	if message =="loose":
		health-=30
		print(health)
		hp_bar.value=health
	if health<0:
		get_tree().reload_current_scene()
