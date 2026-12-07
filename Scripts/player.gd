extends CharacterBody2D

var speed = 300

func _physics_process(_delta: float) -> void:
	# if DialogManager.showing_dialog:
	# 	return

	var x_dir = Input.get_axis("left", "right")
	var y_dir = Input.get_axis("up", "down")

	velocity = Vector2(x_dir, y_dir).normalized() * speed

	move_and_slide()
