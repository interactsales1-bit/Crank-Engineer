extends Node2D

const SPEED :int = 300

func _process(delta: float) -> void:
	position+= transform.x * SPEED * delta

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("hit"):
		body.hit()
		queue_free()

func _on_area_2d_2_body_entered(body: Node2D) -> void:
	queue_free()
