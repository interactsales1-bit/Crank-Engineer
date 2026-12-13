extends Node2D

@export var enemy_scene: PackedScene
@export var enemy_count: int = 5
@export var spawn_radius: float = 100.0 # Keeps them from stacking on the exact same pixel

func _ready():
	spawn_enemies()

func spawn_enemies():
	if enemy_scene == null:
		return
		
	for i in range(enemy_count):
		var new_enemy = enemy_scene.instantiate()
		
		# Spread them out randomly around the spawner so they don't overlap
		var random_offset = Vector2(
			randf_range(-spawn_radius, spawn_radius),
			randf_range(-spawn_radius, spawn_radius)
		)
		new_enemy.global_position = global_position + random_offset
		
		# Use add_child.call_deferred so it safely adds them while the scene is still loading
		get_parent().add_child.call_deferred(new_enemy)
