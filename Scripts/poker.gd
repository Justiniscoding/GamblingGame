extends Node2D

const card_scene = preload("res://Scenes/card.tscn")
const card_script = preload("res://Scripts/card.gd")

var cards: Array[Node]

func deal() -> void:
	for i in 6:
		var rand_card = cards.pick_random()
		rand_card.z_index = 2
		rand_card.move_to(Vector2(57, 123), 45)
		rand_card.flip()

func _ready() -> void:
	for i in 13:
		for j in 4:
			var card = card_scene.instantiate()

			card.card_number = i + 1

			card.suit = j
			card.face_down = true

			card.position.x = 40
			card.position.y = 65

			cards.push_back(card)

			add_child(card)
	
	await get_tree().create_timer(1.5).timeout

	deal()
