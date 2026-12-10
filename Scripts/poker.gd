extends Node2D

const card_scene = preload("res://Scenes/card.tscn")
const card_script = preload("res://Scripts/card.gd")

var cards: Array[Node]
var deck: Array[Node]

var card_positions := [
	Vector2(57, 123),
	Vector2(160, 131),
	Vector2(246, 129),
	Vector2(74, 129),
	Vector2(172, 123),
	Vector2(263, 123)
]

var card_rotations := [
	45, 
	0,
	-45,
	45, 
	0, 
	-45
]

func deal() -> void:
	for i in 6:
		var rand_card = deck.pick_random()
		rand_card.z_index = 999
		rand_card.move_to(card_positions[i], card_rotations[i])

		deck.erase(rand_card)

		# if i == 1 or i == 4:
		# 	get_tree().create_timer(0.3).timeout.connect(func():
		# 		rand_card.flip())

		await rand_card.move_finished
		if i == 1 or i == 4:
			rand_card.flip()
		rand_card.z_index = i + 1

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
			deck.push_back(card)

			add_child(card)
	
	await get_tree().create_timer(1.5).timeout

	deal()
