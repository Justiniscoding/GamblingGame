extends Node2D

var slot_index = 1
var is_spinning = false

var spin_time = 0

var rand_time = 0.5 - randf()

func calculate_win() -> void:
	var icons = []

	for i in range(3):
		icons.push_back($Slots.get_child(i).get_child(0).get_icon())
	
	var prize = 5
	
	if icons[0] == icons[1] and icons[1] == icons[2]:
		prize *= 96 
	elif icons[0] == icons[1] or icons[0] == icons[2] or icons[1] == icons[2]:
		prize *= 32
	elif icons[0] == 0 or icons[1] == 0 or icons[2] == 0:
		prize *= 2
	
	Global.change_money(prize)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("space"):
		if not is_spinning and visible:
			Global.change_money(-10)

			for i in range($Slots.get_child_count()):
				$Slots.get_child(i).get_child(0).start(200 + 150 * i)

			is_spinning = true
	
	if is_spinning:
		spin_time += delta

		for i in range(3):
			if spin_time > 1.5 + i * 0.5 + rand_time:
				get_node("Slots/Slot" + str(i + 1)).get_child(0).stop()

				if i == 2:
					calculate_win()
					rand_time = 0.5 - randf()
					is_spinning = false
					slot_index = 0
					spin_time = 0
