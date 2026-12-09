extends Button

var tween : Tween

@onready var sfx_buttons: AudioStreamPlayer2D = $"../../../sfx_buttons"
@onready var sfx_buttons_2: AudioStreamPlayer2D = $"../../../sfx_buttons2"


func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	pressed.connect(_on_button_pressed)

func _on_mouse_entered():
	if tween and tween.is_valid():
		tween.kill()
	var tween = create_tween()
	tween.tween_property(self, "offset_transform_scale", Vector2(1.1,1.1), 0.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	sfx_buttons.play()
func _on_mouse_exited():
	if tween and tween.is_valid():
		tween.kill()
	var tween = create_tween()
	tween.tween_property(self, "offset_transform_scale", Vector2(1,1), 0.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
func _on_button_pressed():
	sfx_buttons_2.play()
	if tween and tween.is_valid():
		tween.kill()
	var tween = create_tween()
	tween.tween_property(self, "offset_transform_scale", Vector2(1,0.9), 0.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
