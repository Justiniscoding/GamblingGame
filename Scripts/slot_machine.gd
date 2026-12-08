extends Node2D

var slot_index = 1
var is_spinning = false

var spin_time = 0

var rand_time = 0.5 - randf()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("space"):
		if not is_spinning:
			for i in range($Slots.get_child_count()):
				$Slots.get_child(i).get_child(0).start(200 * (i + 1))

			is_spinning = true
	
	if is_spinning:
		spin_time += delta

		for i in range(3):
			if spin_time > 1.5 + i * 0.5 + rand_time:
				get_node("Slots/Slot" + str(i + 1)).get_child(0).stop()

				if i == 2:
					rand_time = 0.5 - randf()
					is_spinning = false
					slot_index = 0
					spin_time = 0
