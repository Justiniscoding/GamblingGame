extends Node2D

enum CardSuit {
	DIAMONDS,
	HEARTS,
	CLUBS,
	SPACES
}

@export var card_number := 13
@export var suit := CardSuit.CLUBS
@export var face_down := true

var target_position: Vector2

func flip() -> void:
	face_down = !face_down

	var to_hide = $Face if face_down else $Pattern
	var to_show = $Pattern if face_down else $Face

	var tween = get_tree().create_tween()

	tween.tween_property(to_hide, "scale:x", 0.0, 0.15)
	tween.tween_property(to_show, "scale:x", 1.0, 0.15)

	tween.play()

func _ready() -> void:
	$Face.frame = suit * 14 + card_number - 1
	$Pattern.frame = 13

	set_process(false)

	move_to(Vector2(300, 130))

	if face_down:
		$Face.scale.x = 0
	else:
		$Pattern.scale.x = 0

func move_to(target: Vector2) -> void:
	target_position = target
	set_process(true)

func _process(delta: float) -> void:
	position = lerp(position, target_position, 1.5 * delta)

	if position.is_equal_approx(target_position):
		print("got here")
		set_process(false)
