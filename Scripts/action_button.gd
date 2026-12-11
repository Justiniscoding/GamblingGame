extends TextureButton

enum ButtonType{
	CHECK,
	FOLD,
	BET,
	RAISE,
	CALL,
	HIT,
	STAND,
	CHEAT
}

@export var type: ButtonType 

signal was_pressed
signal bet(int)

var valid_text = ""
var last_caret = ""

var shake_tween: Tween

var pos: float

func _pressed() -> void:
	if type != ButtonType.BET:
		was_pressed.emit()
		return

	$"Bet Menu/LineEdit".release_focus()
	bet.emit(int($"Bet Menu/LineEdit".text))

func change_button(new_type: ButtonType) -> void:
	texture_normal.region.position.y = new_type * 16

func _ready() -> void:
	pos = position.x

	if type == ButtonType.BET:
		$"Bet Menu".show()
	else:
		$"Bet Menu".hide()
	
	texture_normal = texture_normal.duplicate()

	texture_normal.region.position.y = type * 16

	$"Bet Menu/LineEdit".text_changed.connect(func(text):
		var regex = RegEx.new()
		regex.compile("\\D")
		if regex.search(text) != null:
			$"Bet Menu/LineEdit".text = valid_text
			$"Bet Menu/LineEdit".caret_column = last_caret
		else: 
			valid_text = text
			last_caret = $"Bet Menu/LineEdit".caret_column)
	
	$"Bet Menu/LineEdit".text_submitted.connect(func(_text):
		_pressed())

func shake() -> void:
	if shake_tween and shake_tween.is_running():
		shake_tween.kill()

	shake_tween = get_tree().create_tween()

	shake_tween.tween_property(self, "position:x", pos + randf_range(1, 3), 0.020)
	shake_tween.tween_property(self, "position:x", pos - randf_range(1, 3), 0.040)
	shake_tween.tween_property(self, "position:x", pos, 0.020)

	shake_tween.play()
