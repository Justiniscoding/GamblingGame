extends Node2D

const card_scene = preload("res://Scenes/card.tscn")
const card_script = preload("res://Scripts/card.gd")

var cards: Array[Node]
var deck: Array[Node]
var board: Array[Node]
var hands: Array[Array]

const card_hand_positions := [
	Vector2(57, 123),
	Vector2(160, 131),
	Vector2(246, 129),
	Vector2(74, 129),
	Vector2(172, 123),
	Vector2(263, 123)
]

const card_hand_rotations := [
	45, 
	0,
	-45,
	45, 
	0, 
	-45
]

const discard_position := Vector2(40, -32)

func move_from_deck(pos: Vector2, rot: float) -> Node:
	var rand_card = deck.pick_random()
	rand_card.z_index = 999
	rand_card.move_to(pos, rot)

	deck.erase(rand_card)

	return rand_card

func deal() -> void:
	for i in 6:
		var card = move_from_deck(card_hand_positions[i], card_hand_rotations[i])

		await card.move_finished

		hands[i % 3].push_back(card)

		# if i == 1 or i == 4:
		card.flip()
		card.z_index = i + 1

func flop() -> void:
	await move_from_deck(discard_position, 0).move_finished

	for i in 3:
		var card = move_from_deck(Vector2(80, 66) + Vector2(i * 40, 0), 0)
		board.push_back(card)
		await card.move_finished
		card.z_index = i + 1

	await get_tree().create_timer(0.3).timeout

	for card in board:
		await card.flip()

func turn() -> void:
	await move_from_deck(discard_position, 0).move_finished

	var card = move_from_deck(Vector2(200, 66), 0)
	board.push_back(card)
	await card.move_finished
	card.z_index = 4

	card.flip()

func river() -> void:
	await move_from_deck(discard_position, 0).move_finished

	var card = move_from_deck(Vector2(240, 66), 0)
	board.push_back(card)
	await card.move_finished
	card.z_index = 5

	card.flip()

func return_home() -> void:
	for card in cards:
		if not card.position.is_equal_approx(Vector2(40, 65)):
			card.move_to(Vector2(40, 65), 0)

			if not card.face_down:
				card.flip()

			deck.push_back(card)

func reset_game() -> void:
	return_home()
	board = []
	hands = [[], [], []]

func _ready() -> void:
	Engine.time_scale = 16.0
	hands = [[], [], []]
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
	
	await deal()
	await flop()
	await turn()
	await river()

	for hand in hands:
		print("hand")
		for card in hand:
			print(card)

	# await get_tree().create_timer(2).timeout
	#
	# reset_game()
