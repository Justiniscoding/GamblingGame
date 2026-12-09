extends Interactable

var playing_dialog = false
var speed = 50
var minWaitTime = 3
var maxWaitTime = 6

@onready var navAgent = $NavigationAgent2D
var currentSpot: Node2D
var isWaiting = false

func _ready() -> void:
	super()

	navAgent.navigation_finished.connect(hasArrived)
	await get_tree().physics_frame
	goToNextMarker()
	
func interaction() -> void:
	DialogManager.load_dialog(["i am an npc", "i do npc things"], load("res://icon.svg"))
	playing_dialog = true

func exited() -> void:
	playing_dialog = false
	
func walk(targetX, targetY, thisDialog) -> bool:
	var deltaX = targetX - position.x
	var deltaY = targetY - position.y
	var atX
	var atY
	if DialogManager.showing_dialog && thisDialog:
		return false
	else:
		if abs(deltaX) <= 2:
			atX = true
		else:
			var directionX = sign(deltaX)
			position.x += directionX * 0.5
			atX = false
	
		if abs(deltaY) <= 2:
			atY = true
		else:
			var directionY = sign(deltaY)
			position.y += directionY * 0.5
			atY = false
	
		if atX && atY:
			return true
		else:
			return false
	

func goToNextMarker() -> void:
	var possibleMarkers = get_tree().get_nodes_in_group("npc_markers")
	possibleMarkers.erase(currentSpot)
	if possibleMarkers.is_empty():
		return
	currentSpot = possibleMarkers.pick_random()
	navAgent.target_position = currentSpot.global_position
	isWaiting = false
	
	
func hasArrived() -> void:
	isWaiting = true
	await get_tree().create_timer(randf_range(minWaitTime, maxWaitTime)).timeout
	goToNextMarker()


func _physics_process(_delta: float) -> void:
	#walk(1000, 500, playing_dialog)
	if DialogManager.showing_dialog && playing_dialog:
		return
	if not isWaiting or not navAgent.is_navigation_finished():
		var nextPoint = navAgent.get_next_path_position()
		global_position = global_position.move_toward(nextPoint, speed * _delta)
