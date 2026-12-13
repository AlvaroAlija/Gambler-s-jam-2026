extends Node2D

@export var player: CharacterBody2D
@export var change_interval:= 5.0
@onready var label:= $Label

@onready var enemy_spawn: Label = $CanvasLayer/enemy_spawn
@onready var friction: Label = $CanvasLayer/friction
@onready var platforms: Label = $CanvasLayer/platforms
@onready var gravity: Label = $CanvasLayer/gravity

@onready var animated_sprite:= $CanvasLayer/Node2D/AnimatedSprite2D

@onready var right: CPUParticles2D = $CanvasLayer/right
@onready var mid_right: CPUParticles2D = $CanvasLayer/mid_right
@onready var mid_left: CPUParticles2D = $CanvasLayer/mid_left
@onready var left: CPUParticles2D = $CanvasLayer/left

@onready var bird_spawn_area: Area2D = $"../bird_spawn_area"



enum State {
	GRAVITY,
	ENEMY_SPAWN,
	FRICTION,
	PLATFORMS_SPEED
}

var current_state: State
var timer:= 0.0

func _ready():
	if player == null:
		push_error("Player no está asignado al controlador")
		return

	randomize()
	_change_state()


func _process(delta):
	timer -= delta

	if timer <= 0.0:
		_change_state()


func _change_state():
	var previous_state = current_state if timer != 0.0 else -1

	var new_state = randi_range(0, State.size() - 1)

	while new_state == previous_state:
		new_state = randi_range(0, State.size() - 1)

	_deactivate_state(current_state)
	current_state = new_state
	_activate_state(current_state)

	timer = change_interval


func _activate_state(state: State):
	match state:
		State.GRAVITY:
			print("Gravedad al 11")
			
			animated_sprite.play("mid_right")
			await animated_sprite.animation_finished
			gravity.offset_transform_scale = Vector2(0.85,0.85)
			mid_right.emitting=true
			animated_sprite.play("idle")
		State.ENEMY_SPAWN:
			print("Spawn al 11")
			bird_spawn_area.spawn()

			var spawners: Array = get_tree().get_nodes_in_group("enemy_spawner")
			print("Spawners encontrados: ", spawners.size())

			for spawner in spawners:
				spawner.interval = 2.0
				spawner.timer = min(spawner.timer, 1.0)

			enemy_spawn.offset_transform_scale = Vector2(0.85, 0.85)

			animated_sprite.play("left")
			await animated_sprite.animation_finished
			left.emitting = true
			animated_sprite.play("idle")
		State.PLATFORMS_SPEED:
			print("Plataformas al 11")
			animated_sprite.play("right")
			await animated_sprite.animation_finished
			right.emitting = true
			animated_sprite.play("idle")
			platforms.offset_transform_scale = Vector2(0.9, 0.9)

			var platforms: Array = get_tree().get_nodes_in_group("platforms")

			for platform in platforms:
				platform.get_node("AnimationPlayer").speed_scale = 3.0
		State.FRICTION:
			print("Salto al 11")
			animated_sprite.play("mid_left")
			await animated_sprite.animation_finished
			mid_left.emitting = true
			animated_sprite.play("idle")
			friction.offset_transform_scale = Vector2(0.85,0.85)
			player.friction = 5
			player.acceleration = 1500
			player.particles = true

func _deactivate_state(state: State):
	match state:
		State.GRAVITY:
			print("Gravedad normal")
			mid_right.emitting=false
			gravity.offset_transform_scale = Vector2(0.47,0.47)
		State.ENEMY_SPAWN:
			print("Spawn normal")
			left.emitting = false
			enemy_spawn.offset_transform_scale = Vector2(0.47,0.47)
			var spawners: Array = get_tree().get_nodes_in_group("enemy_spawner")
			
			for spawner in spawners:
				spawner.interval = 5
		State.PLATFORMS_SPEED:
			print("Plataformas normales")
			right.emitting = false
			platforms.offset_transform_scale = Vector2(0.47,0.47)
			var platforms: Array = get_tree().get_nodes_in_group("platforms")

			for platform in platforms:
				platform.get_node("AnimationPlayer").speed_scale = 1
		State.FRICTION:
			print("Salto normal")
			mid_left.emitting = false
			friction.offset_transform_scale = Vector2(0.47,0.47)
			player.friction = 5000
			player.acceleration = 2500
			player.particles = false
func _physics_process(delta: float) -> void:
	if player == null:
		return

	if current_state == State.GRAVITY:
		await get_tree().create_timer(1).timeout
		player.velocity.y = -175
