extends Control

@onready var sfx: HSlider = $VBoxContainer/sfx
@onready var music: HSlider = $VBoxContainer/music



func _on_play_pressed() -> void:
	await get_tree().create_timer(0.3).timeout
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")


func _on_quit_pressed() -> void:
	await get_tree().create_timer(0.3).timeout
	get_tree().quit()


func _process(delta: float) -> void:
	AudioServer.set_bus_volume_linear(2, music.value)
	AudioServer.set_bus_volume_linear(1, sfx.value)
