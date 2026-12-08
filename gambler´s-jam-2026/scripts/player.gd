
extends CharacterBody2D

@export var SPEED: float = 500.0
@export var JUMP_VELOCITY: float = -800.0
@export var acceleration: float = 2500.0
@export var friction: float = 5000.0
@export var gravity_scale: float = 1.0
@export var coyote_time: float = 0.15

var particles = false
var coyote_timer: float = 0.0
var is_dead := false

func _ready() -> void:
	print(get_gravity())

func _physics_process(delta: float) -> void:
	if is_dead:
		return

	if is_on_floor():
		coyote_timer = coyote_time
		if particles:
			$CPUParticles2D.emitting = true
	else:
		$AnimatedSprite2D.play("jump")
		coyote_timer = max(coyote_timer - delta, 0.0)
		velocity += get_gravity() * gravity_scale * delta
		$CPUParticles2D.emitting = false

	if Input.is_action_just_pressed("ui_accept") and coyote_timer > 0.0:
		velocity.y = JUMP_VELOCITY
		coyote_timer = 0.0

	var direction := Input.get_axis("left", "right")

	if is_on_floor():
		if direction == 0:
			velocity.x = move_toward(velocity.x, 0.0, friction * delta)
			$AnimatedSprite2D.play("idle")
		else:
			velocity.x = move_toward(velocity.x, direction * SPEED, acceleration * delta)
			$AnimatedSprite2D.play("move")
	else:
		velocity.x = direction * SPEED

	# Mantener la última orientación
	if direction != 0:
		$AnimatedSprite2D.flip_h = direction < 0

	move_and_slide()


func die() -> void:
	if is_dead:
		return

	is_dead = true
	velocity = Vector2.ZERO
	$CPUParticles2D.emitting = false
	$AnimatedSprite2D.play("die")

	await $AnimatedSprite2D.animation_finished
	get_tree().reload_current_scene()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.die()
