extends Node2D

@export var enemy: PackedScene
@export var interval: float = 5.0

var timer: float = 0.0

func _process(delta: float) -> void:
	timer = min(timer, interval)
	timer -= delta

	if timer <= 0.0:
		spawn_enemy()
		timer = interval

func spawn_enemy() -> void:
	if enemy == null:
		return
	var new_enemy := enemy.instantiate()
	get_tree().current_scene.add_child(new_enemy)
	new_enemy.global_position = global_position
