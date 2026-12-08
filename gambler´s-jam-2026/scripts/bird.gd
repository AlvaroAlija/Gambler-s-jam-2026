extends CharacterBody2D

@export var direction:= -1
const SPEED := 600

func _ready() -> void:
	velocity.x = direction * SPEED
	await get_tree().create_timer(15).timeout
	queue_free()
func _physics_process(delta: float) -> void:
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.die()
