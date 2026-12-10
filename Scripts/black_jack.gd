extends Node2D

var cards: Array
var numOfHearts
var numOfSpades
var numOfDiamonds
var numOfClubs
var currentSuite
var numToSubtract
var cardToAdd
var counter = 0

var numOf11s = 0

var yourHand: Array
var player1Hand: Array
var player2Hand: Array
var player3Hand:Array

var gameIsOver = false
var currentTurn = 4

func initDeck() -> void:
	for i in 52:
		var currentCardNum = i + 1
		if currentCardNum <= 13:
			currentSuite = "Hearts"
			numToSubtract = 0
		elif currentCardNum <= 26:
			currentSuite = "Spades"
			numToSubtract = 13
		elif currentCardNum <= 39:
			currentSuite = "Diamonds"
			numToSubtract = 26
		elif currentCardNum <= 52:
			currentSuite = "Clubs"
			numToSubtract = 39

			
		var cardMinus = currentCardNum - numToSubtract
		if cardMinus == 1:
			cardToAdd = "Ace of " + currentSuite
		elif cardMinus <= 10:
			cardToAdd = str(cardMinus) + " of " + currentSuite
		elif cardMinus == 11:
			cardToAdd = "Jack of " + currentSuite
		elif cardMinus == 12:
			cardToAdd = "Queen of " + currentSuite
		elif cardMinus == 13:
			cardToAdd = "King of " + currentSuite
			
		cards.append(cardToAdd)

func _ready() -> void:
	initDeck()
	initialDeal()
	print(player1Hand)
	print(getValueOfHand(player1Hand))

#func _physics_process(delta: float) -> void:
	#while !gameIsOver:
		#if currentTurn != 4:
			#
	
func initialDeal() -> void:
	for i in 2:	
		var player1Card = cards.pick_random()
		player1Hand.append(player1Card)
		cards.erase(player1Card)
	for i in 2:	
		var player2Card = cards.pick_random()
		player2Hand.append(player2Card)
		cards.erase(player2Card)
	for i in 2:	
		var player3Card = cards.pick_random()
		player3Hand.append(player3Card)
		cards.erase(player3Card)
	for i in 2:	
		var yourCard = cards.pick_random()
		yourHand.append(yourCard)
		cards.erase(yourCard)

func getValueOfHand(hand: Array) -> int:
	var handValue = 0
	var acesInHand = 0
	for i in hand:
		var currentCardSuite
		if i.contains("Hearts"):
			currentSuite = "Hearts"
		elif i.contains("Diamonds"):
			currentSuite = "Diamonds"
		elif i.contains("Spades"):
			currentSuite = "Spades"
		elif i.contains("Clubs"):
			currentSuite = "Clubs"
		
		if i.contains("King") or i.contains("Jack") or i.contains("Queen"):
			handValue += 10
		elif !i.contains("Ace"): 
			i.replace(" of " + currentSuite, "")
			handValue += int(i)
		else:
			acesInHand += 1
	numOf11s = 0
	for i in acesInHand:
		var aceValue = 11
		if handValue + aceValue > 21 or numOf11s >= 1:
			aceValue = 1
		else:
			numOf11s += 1
		handValue += aceValue
		
	return handValue

func deal(playerNum) -> void:
	var cardToDeal = cards.pick_random()
	cards.erase(cardToDeal)
	
	if playerNum == 1:
		player1Hand.append(cardToDeal)
	if playerNum == 2:
		player2Hand.append(cardToDeal)
	if playerNum == 3:
		player3Hand.append(cardToDeal)
	if playerNum == 4:
		yourHand.append(cardToDeal)
		
	
	

	
		
