extends Control
@onready var panel: Panel = $CanvasLayer/Panel
@onready var panel2: Panel = $CanvasLayer/Panel2


func _ready() -> void:
	HurtBox.received.connect(door)
	panel.visible=false
	panel2.visible=false
func door(massege):
	if massege=="closed_door2":
		panel.visible=false
		panel2.visible=false
	if massege=="open_door":
		panel.visible=true
		panel2.visible=true
	if massege=="closed_door":
		panel.visible=false
		panel2.visible=false
func _on_timer_timeout() -> void:
	HurtBox.send("closed_door")
