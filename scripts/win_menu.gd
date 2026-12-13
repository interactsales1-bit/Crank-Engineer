extends Control


func _on_play_again_pressed() -> void:
	get_tree().change_scene_to_file("res://game.tscn")
	
func _on_quit_button_pressed() -> void:
	get_tree().quit()
func _ready() -> void:
	$Panel/min.text = "%02d:" %MyTimer.minutes
	$Panel/sec.text = "%02d." % MyTimer.seconds
	$Panel/milisec.text = "%03d" % MyTimer.msec
