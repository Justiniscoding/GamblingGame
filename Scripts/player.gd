extends CharacterBody2D

const speed = 300
const acceleration = 0.2
const decelleration = 0.3

func _physics_process(_delta: float) -> void:
	# if DialogManager.showing_dialog:
	# 	return

	var x_dir = Input.get_axis("left", "right")
	var y_dir = Input.get_axis("up", "down")

	var movement_vector = Vector2(x_dir, y_dir).normalized() * speed

	if movement_vector != Vector2.ZERO:
		velocity = lerp(velocity, movement_vector, acceleration)
	else:
		velocity = lerp(velocity, Vector2.ZERO, decelleration)

	move_and_slide()
