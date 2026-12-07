extends Node2D

var player

func _ready() -> void:
	$AnimatedSprite2D.frame = 0

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body
		$AnimatedSprite2D.play("default")
		await get_tree().create_timer(1.05).timeout
		damage()
		queue_free()
func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = null
func damage():
	if player:
		player.die()
		queue_free()
