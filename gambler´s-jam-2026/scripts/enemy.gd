extends CharacterBody2D

const SPEED = 200

var target: CharacterBody2D

func _ready():
	target = get_tree().get_first_node_in_group("player")


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if target == null:
		return

	var direction = sign(target.global_position.x - global_position.x)

	velocity.x = direction * SPEED
	
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
	elif velocity.x > 0:
		$AnimatedSprite2D.flip_h = false



	move_and_slide()
