extends Node2D

const card_scene = preload("res://Scenes/card.tscn")
const card_script = preload("res://Scripts/card.gd")


var cards: Array
var numOfHearts
var numOfSpades
var numOfDiamonds
var numOfClubs
var currentSuite
var numToSubtract
var cardToAdd
var counter = 0

var machine

var hitPressed = false
var standPressed = false

var bet

var numOf11s = 0

var yourHand: Array
var player1Hand: Array
var player2Hand: Array
var player3Hand:Array

var player1Score
var player2Score
var player3Score
var yourScore

var gameIsOver = false
var currentTurn = 1

var deck: Array

func initDeck() -> void:
	for i in 13:
		for j in 4:
			var card = card_scene.instantiate()

			card.card_number = i + 1

			card.suit = j
			card.face_down = true

			card.position.x = 122
			card.position.y = 76

			cards.push_back(card)
			deck.push_back(card)

			add_child(card)

func _ready() -> void:
	$LineEdit.grab_focus()
	$LineEdit.modulate.a = 0.0
	$LineEdit.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	$LineEdit.max_length = 4
	set_physics_process(false)

func _physics_process(delta: float) -> void:
	if !gameIsOver:
		if currentTurn != 2:
			var playerTurnNum
			var stand = false
			if currentTurn == 1:
				stand = false
				while not stand:
					var playerHandValue = getValueOfHand(player1Hand)
					if playerHandValue <= 17:
						deal(1)
						return
					else:
						player1Score = getValueOfHand(player1Hand)
						stand = true
						currentTurn += 1
			if currentTurn == 3:
				stand = false
				while not stand:
					var playerHandValue = getValueOfHand(player2Hand)
					if playerHandValue <= 17:
						deal(2)
						return
					else:
						player2Score = getValueOfHand(player1Hand)
						stand = true
						currentTurn += 1
			if currentTurn == 4:
				if player3Hand[0].face_down:
					player3Hand[0].flip()
				stand = false
				while not stand:
					var playerHandValue = getValueOfHand(player3Hand)
					if playerHandValue <= 17:
						deal(3)
						return
					else:
						player3Score = getValueOfHand(player3Hand)
						stand = true
						currentTurn += 1
						gameIsOver = true
		else:
			$AnimatedSprite2D3.visible = true
			$AnimatedSprite2D4.visible = true
			$Hit.visible = true
			$Stand.visible = true
			if hitPressed:
				deal(4)
				hitPressed = false
			if standPressed:
				yourScore = getValueOfHand(yourHand)
				currentTurn += 1
				standPressed = false
				$Hit.hide()
				$Stand.hide()
				$AnimatedSprite2D3.hide()
				$AnimatedSprite2D4.hide()
	else:
		gameOver()			
	
func initialDeal() -> void:
	for i in 2:	
		var player1Card = deck.pick_random()
		player1Hand.append(player1Card)
		player1Card.z_index = 999
		player1Card.move_to(Vector2(57 + (8 * i),121 + (3 * i)), 45)
		player1Card.flip()
		deck.erase(player1Card)
		await get_tree().create_timer(0.5).timeout
		player1Card.z_index = 700 + i
	for i in 2:	
		var yourCard = deck.pick_random()
		yourHand.append(yourCard)
		deck.erase(yourCard)
		yourCard.z_index = 999
		yourCard.move_to(Vector2(160 + (8 * i),129 + (0 * i)), 0)
		yourCard.flip()
		await get_tree().create_timer(0.5).timeout
		yourCard.z_index = 700 + i
	for i in 2:	
		var player2Card = deck.pick_random()
		player2Hand.append(player2Card)
		deck.erase(player2Card)
		player2Card.z_index = 999
		player2Card.move_to(Vector2(265 + (0 * i),119 - (13 * i)), -45)
		player2Card.flip()
		await get_tree().create_timer(0.5).timeout
		player2Card.z_index = 700 + i
	for i in 2:	
		var player3Card = deck.pick_random()
		player3Hand.append(player3Card)
		deck.erase(player3Card)
		player3Card.z_index = 999
		player3Card.move_to(Vector2(160 + (8 * i),62 - (0 * i)), 0)
		if i != 0:
			player3Card.flip()
		await get_tree().create_timer(0.5).timeout
		player3Card.z_index = 700 + i
	

func getValueOfHand(hand: Array) -> int:
	var handValue = 0
	var acesInHand = 0
	for card in hand:
		if card.card_number >= 10:
			handValue += 10
		elif card.card_number != 1: 
			handValue += int(card.card_number)
		else:
			acesInHand += 1

	numOf11s = 0

	for card in acesInHand:
		var aceValue = 11

		if handValue + aceValue > 21 or numOf11s >= 1:
			aceValue = 1
		else:
			numOf11s += 1
		handValue += aceValue
		
	return handValue

func deal(playerNum) -> void:
	set_physics_process(false)
	var cardToDeal = deck.pick_random()
	deck.erase(cardToDeal)
	#await get_tree().create_timer(0.5).timeout
	if playerNum == 1:
		await get_tree().create_timer(randf_range(1, 2)).timeout
		player1Hand.append(cardToDeal)
		cardToDeal.z_index = 999
		cardToDeal.move_to(Vector2(57 + (8 * (player1Hand.size() - 1)),121 + (3 * (player1Hand.size() -1))), 45)
		cardToDeal.flip()
		await cardToDeal.move_finished
		cardToDeal.z_index = 750 + player1Hand.size()
	if playerNum == 2:
		await get_tree().create_timer(randf_range(1, 2)).timeout
		player2Hand.append(cardToDeal)
		cardToDeal.z_index = 999
		cardToDeal.move_to(Vector2(Vector2(265 + (0 * (player2Hand.size() -1)),119 - (13 * (player2Hand.size()-1)))), -45)
		cardToDeal.flip()
		await cardToDeal.move_finished
		cardToDeal.z_index = 750 + player2Hand.size()
	if playerNum == 3:
		await get_tree().create_timer(randf_range(1, 2)).timeout
		player3Hand.append(cardToDeal)
		cardToDeal.z_index = 999
		cardToDeal.move_to(Vector2(Vector2(160 + (8 * (player3Hand.size() -1)),62 - (0 * (player3Hand.size()-1)))), 0)
		cardToDeal.flip()
		await cardToDeal.move_finished
		cardToDeal.z_index = 750 + player3Hand.size()
	if playerNum == 4:
		yourHand.append(cardToDeal)
		cardToDeal.z_index = 999
		cardToDeal.move_to(Vector2(Vector2(160 + (8 * (yourHand.size() -1)),129 - (0 * (yourHand.size() -1)))), 0)
		cardToDeal.flip()
		await cardToDeal.move_finished
		cardToDeal.z_index = 750 + yourHand.size()

	
	set_physics_process(true)
		
	
func gameOver() -> void:
	set_physics_process(false)
	$Label.show()
	if getValueOfHand(yourHand) > 21:
		$Label.text = "BUST YOU LOSE"
	elif yourHand.size() == 2 and getValueOfHand(yourHand):
		$Label.text = "BLACKJACK"
		Global.change_money(int(bet) * 3)
	elif getValueOfHand(yourHand) > getValueOfHand(player3Hand) or getValueOfHand(player3Hand) > 21:
		$Label.text = "YOU WIN"
		Global.change_money(int(bet) * 2)
	elif getValueOfHand(yourHand) == getValueOfHand(player3Hand):
		$Label.text = "PUSH"
		Global.change_money(int(bet))
	else:
		$Label.text = "YOU LOSE"	
	await get_tree().create_timer(2).timeout
	reset_game()

func _on_button_pressed() -> void:
	bet = $LineEdit.text
	$AnimatedSprite2D.hide()
	$AnimatedSprite2D2.hide()
	$Button.hide()
	$Label2.hide()
	initDeck()
	Global.change_money(-1 * int(bet))
	set_physics_process(false)
	await initialDeal()
	set_physics_process(true)
	
func return_home() -> void:
	for card in cards:
		if not card.position.is_equal_approx(Vector2(122, 76)):
			card.move_to(Vector2(122, 76), 0)

			if not card.face_down:
				card.flip()

			deck.push_back(card)

func reset_game() -> void:
	$AnimatedSprite2D.show()
	$AnimatedSprite2D2.show()
	$Button.show()
	$Label2.show()
	$LineEdit.text = ""
	$Label2.text = ""
	$Label.hide()
	yourHand = []
	player1Hand = []
	player2Hand = []
	player3Hand = []
	gameIsOver = false
	currentTurn = 1
	numOf11s = 0
	hitPressed = false
	standPressed = false

	return_home()

func _on_line_edit_text_changed(new_text: String) -> void:
	$Label2.text = new_text
	pass # Replace with function body.


func _on_hit_pressed() -> void:
	hitPressed = true # Replace with function body.


func _on_stand_pressed() -> void:
	standPressed = true # Replace with function body.
