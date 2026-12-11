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

enum PokerHand{
	HIGH_CARD,
	PAIR,
	TWO_PAIR,
	THREE_OF_A_KIND,
	STRAIGHT,
	FLUSH,
	FULL_HOUSE,
	FOUR_OF_A_KIND, 
	STRAIGHT_FLUSH
}

var pool := 0
var turn_number = 0
var in_for = [0, 0, 0]
var first_check = -1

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

func cmax(numa, numb) -> int:
	if numa == 1:
		return numa
	if numb == 1:
		return numb

	return max(numa, numb)

func calculate_win() -> void:
	for hand in hands:
		var total_cards = hand.duplicate()
		total_cards.append_array(board)

		total_cards.sort_custom(func(a, b):
			return a.card_number < b.card_number)

		var best_hand := PokerHand.HIGH_CARD
		var hand_high_card = 0
		var other_high_card = 0
	
		var total_highest = 0
		var total_second_highest = 0

		for i in 7:
			for j in range(i + 1, 7):
				var highest = 0
				var second_highest = 0

				var num_suites := [0, 0, 0, 0]
				var appearances := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

				for index in total_cards.size():
					if index == i or index == j:
						continue
					
					var card = total_cards[index]

					num_suites[card.suit] += 1
					appearances[card.card_number - 1] += 1

					if card.card_number > highest:
						second_highest = highest
						highest = card.card_number
					elif card.card_number > second_highest:
						second_highest = card.card_number
				
				var pair_count = 0
				var three_of_a_kind_count = 0

				if best_hand == PokerHand.HIGH_CARD and hand_high_card < highest:
					hand_high_card = highest

				for card_number in 13:
					if appearances[card_number] == 4 and best_hand <= PokerHand.FOUR_OF_A_KIND:
						best_hand = PokerHand.FOUR_OF_A_KIND
						hand_high_card = card_number
					if appearances[card_number] == 3:
						three_of_a_kind_count += 1
						if best_hand <= PokerHand.THREE_OF_A_KIND:
							if best_hand == PokerHand.THREE_OF_A_KIND:
								hand_high_card = cmax(card_number, hand_high_card)
							else:
								hand_high_card = card_number
							best_hand = PokerHand.THREE_OF_A_KIND
					if appearances[card_number] == 2:
						pair_count += 1
						if best_hand <= PokerHand.PAIR:
							if best_hand == PokerHand.PAIR:
								hand_high_card = cmax(card_number, hand_high_card)
							else:
								hand_high_card = card_number

							best_hand = PokerHand.PAIR

				var is_flush = false
				var is_straight = false

				for start in 10:
					var segment_straight = true

					for card_index in range(start, start + 5):
						# ace is 1 but can also appear at end straight
						if card_index != 13 and appearances[card_index] != 1 or card_index == 13 and appearances[0] != 1:
							segment_straight = false
							break
					
					if segment_straight:
						is_straight = true
						break

				for suit in num_suites:
					if suit == 5:
						is_flush = true

						if best_hand <= PokerHand.FLUSH:
							if best_hand == PokerHand.FLUSH:
								hand_high_card = cmax(hand_high_card, highest)
							else:
								hand_high_card = highest

							best_hand = PokerHand.FLUSH

				if pair_count == 2 and best_hand <= PokerHand.TWO_PAIR:
					best_hand = PokerHand.TWO_PAIR
				if pair_count == 1 and three_of_a_kind_count == 1 and best_hand <= PokerHand.FULL_HOUSE:
					best_hand = PokerHand.FULL_HOUSE

				if is_straight and is_flush:
					if best_hand == PokerHand.STRAIGHT_FLUSH:
						hand_high_card = cmax(highest, hand_high_card)
					else:
						hand_high_card = highest

					best_hand = PokerHand.STRAIGHT_FLUSH
				elif is_straight and best_hand <= PokerHand.STRAIGHT:
					if best_hand == PokerHand.STRAIGHT:
						hand_high_card = cmax(highest, hand_high_card)
					else:
						hand_high_card = highest

					best_hand = PokerHand.STRAIGHT
				elif is_flush and best_hand <= PokerHand.FLUSH:
					if best_hand == PokerHand.FLUSH:
						hand_high_card = cmax(highest, hand_high_card)
					else:
						hand_high_card = highest

					best_hand = PokerHand.FLUSH


				total_highest = cmax(highest, total_highest)
				total_second_highest = cmax(second_highest, total_second_highest)

		other_high_card = total_second_highest if hand_high_card == total_highest else total_highest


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

func hide_buttons() -> void:
	$Bet.get_node("Bet Menu/LineEdit").text = ""
	$Bet.hide()
	$Call.hide()
	$Check.hide()

func increase_pool(amount: int) -> void:
	pool += amount

	$Pool.text = "$" + str(pool)

func show_next_cards() -> void:
	if board.size() == 0:
		await flop()
	elif board.size() == 3:
		await turn()
	else:
		await river()

func cpu_actions() -> void:
	hide_buttons()

	await get_tree().create_timer(randf_range(1, 3)).timeout

	if turn_number == 0:
		if hands[0][0].card_number == hands[0][1].card_number:
			var amount = randi_range(5, 15) + hands[0][1].card_number
			increase_pool(amount)
			in_for[0] = amount
		elif hands[0][0].suit == hands[0][1].suit:
			var amount = randi_range(2, 10)
			increase_pool(amount)
			in_for[0] = amount
		elif randf() > 0.75:
			var amount = randi_range(2, 5)
			increase_pool(amount)
			in_for[0] = amount
		else:
			first_check = 0
	if turn_number == 2:
		if pool != 0:
			if hands[0][0].card_number == hands[0][1].card_number:
				in_for[2] = pool
			elif hands[0][0].suit == hands[0][1].suit and randf() > 0.5:
				in_for[2] = pool
			
	turn_number += 1

	if in_for[0] == in_for[1] and in_for[0] == in_for[2] and first_check == -1 and pool != 0:
		print(in_for)
		show_next_cards()

	if turn_number % 3 == 1:
		if pool != 0:
			$Bet.change_button($Bet.ButtonType.RAISE)
		$Bet.show()

		if in_for[1] != pool:
			$Call.show()
		else:
			$Check.show()
	else:
		if first_check == (turn_number % 3):
			show_next_cards()
			first_check = -1

		cpu_actions()

func _ready() -> void:
	hide_buttons()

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

	cpu_actions()

	$Bet.bet.connect(func (amount: int):
		if amount > Global.money or amount == 0 or is_nan(amount):
			$Bet.shake()
		else:
			increase_pool(amount)
			Global.change_money(-amount)
			cpu_actions())
	
	$Call.was_pressed.connect(func ():
		if in_for[0] > Global.money:
			$Call.shake()
		else:
			Global.change_money(in_for[0] - in_for[1])
			pool += in_for[0] - in_for[1]
			in_for[1] = in_for[0]
			first_check = -1
			cpu_actions())

	#
	# $Next.pressed.connect(func():
	# 	cpu_actions())
