extends Area2D

@export var bird : PackedScene
@export var spawn_count : int = 4
@export var target : CharacterBody2D
func spawn():
	if bird:
		var rect = $CollisionShape2D.shape
		var half_extents : Vector2 = rect.size * 0.5
		for i in range(spawn_count):
			var local_offset := Vector2(
				randf_range(-half_extents.x, half_extents.x),
				randf_range(-half_extents.y, half_extents.y)
			)
			var instance := bird.instantiate()
			instance.global_position = $CollisionShape2D.to_global(local_offset)
			get_tree().current_scene.add_child(instance)
func _physics_process(delta: float) -> void:
	global_position.x = target.global_position.x + 2225
