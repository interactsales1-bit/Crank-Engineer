extends Control
@onready var panel: Panel = $CanvasLayer/Panel


func _ready() -> void:
	HurtBox.received.connect(door)
	panel.visible=false
func door(massege):
	if massege=="closed_door2":
		panel.visible=false
	if massege=="open_door":
		panel.visible=true
	if massege=="closed_door":
		panel.visible=false
		
func _on_timer_timeout() -> void:
	HurtBox.send("closed_door")
