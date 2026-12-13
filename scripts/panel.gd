extends Panel
var time: float = 0.0
var minutes: int = 0
var seconds: int = 0
var msec: int = 0
@onready var timer: Timer = $Timer

func _process(delta) -> void:
	time += delta
	msec = fmod(time, 1) * 100
	seconds = fmod(time, 60)
	minutes = fmod(time, 3600) / 60
	
 
func stop() -> void:
	set_process(false)
func start() -> void:
	set_process(true)
	minutes=0
	msec=0
	seconds=0
	time=0.0
func get_time_formatted() -> String:
	return "%02d:%02d.%03d" % [minutes, seconds, msec]
func _ready() -> void:
	stop()
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("E"):
		pass

func _on_play_again_pressed() -> void:
	start()
