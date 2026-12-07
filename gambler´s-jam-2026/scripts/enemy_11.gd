extends Node2D

@export var player: CharacterBody2D
@export var change_interval:= 5.0
@onready var label:= $Label

@onready var enemy_spawn: Label = $CanvasLayer/enemy_spawn
@onready var jump: Label = $CanvasLayer/jump
@onready var platforms: Label = $CanvasLayer/platforms
@onready var gravity: Label = $CanvasLayer/gravity

@onready var animated_sprite:= $CanvasLayer/Node2D/AnimatedSprite2D

@onready var top_right: CPUParticles2D = $CanvasLayer/top_right
@onready var top_left: CPUParticles2D = $CanvasLayer/top_left



enum State {
	GRAVITY,
	ENEMY_SPAWN,
	JUMP_FORCE,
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
			gravity.offset_transform_scale = Vector2(1.5,1.5)
			animated_sprite.play("top_right")
			await animated_sprite.animation_finished
			top_right.emitting=true
			animated_sprite.play("idle")
		State.ENEMY_SPAWN:
			print("Spawn al 11")

			var spawners: Array = get_tree().get_nodes_in_group("enemy_spawner")
			print(spawners.size())
			for spawner in spawners:
				spawner.interval = 1
			enemy_spawn.offset_transform_scale = Vector2(1.5,1.5)
			animated_sprite.play("top_left")
			await animated_sprite.animation_finished
			top_left.emitting = true
			animated_sprite.play("idle")
		State.PLATFORMS_SPEED:
			print("Plataformas al 11")
			platforms.offset_transform_scale = Vector2(1.5, 1.5)

			var platforms: Array = get_tree().get_nodes_in_group("platforms")

			for platform in platforms:
				platform.get_node("AnimationPlayer").speed_scale = 5.0
		State.JUMP_FORCE:
			print("Salto al 11")
			jump.offset_transform_scale = Vector2(1.5,1.5)
			player.JUMP_VELOCITY = -400

func _deactivate_state(state: State):
	match state:
		State.GRAVITY:
			print("Gravedad normal")
			top_right.emitting=false
			gravity.offset_transform_scale = Vector2(1,1)
		State.ENEMY_SPAWN:
			print("Spawn normal")
			top_left.emitting = false
			enemy_spawn.offset_transform_scale = Vector2(1,1)
			var spawners: Array = get_tree().get_nodes_in_group("enemy_spawner")
			
			for spawner in spawners:
				spawner.interval = 5
		State.PLATFORMS_SPEED:
			print("Plataformas normales")
			platforms.offset_transform_scale = Vector2(1,1)

			var platforms: Array = get_tree().get_nodes_in_group("platforms")

			for platform in platforms:
				platform.get_node("AnimationPlayer").speed_scale = 1
		State.JUMP_FORCE:
			print("Salto normal")
			jump.offset_transform_scale = Vector2(1,1)
			player.JUMP_VELOCITY = -800
func _physics_process(delta: float) -> void:
	if player == null:
		return

	if current_state == State.GRAVITY:
		player.velocity.y = -200
