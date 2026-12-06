extends CharacterBody2D

@export var speed_scale := 1

func _ready() -> void:
	$AnimationPlayer.speed_scale = speed_scale
func update_speed(speed: int):
	$AnimationPlayer.speed_scale = speed_scale
