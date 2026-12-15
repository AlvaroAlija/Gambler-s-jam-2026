extends Node

var current_level := 0

var level_paths := [
	"res://scenes/main_menu.tscn",
	"res://scenes/level_1.tscn",
	"res://scenes/level_2.tscn",
	"res://scenes/level_3.tscn"
]
func get_current_level_path() -> String:
	return level_paths[current_level]

func go_to_next_level():
	current_level += 1
	print("Siguiente nivel:", current_level)
	if current_level < level_paths.size():
		get_tree().change_scene_to_file(level_paths[current_level])
	else:
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
