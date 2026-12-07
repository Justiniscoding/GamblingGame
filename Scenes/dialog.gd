extends CanvasLayer

const TEXT_DELAY = 35 / 1000.0

var dialog_array: Array[String] = []

var text_timer = 0
var line_index = 0 
var char_index = 0
var showing_text = false

func _ready() -> void:
	set_process(false)

	load_dialog(["this dialog system works", "isaiah is a jew"], load("res://icon.svg"))

func load_dialog(dialog: Array[String], image: CompressedTexture2D) -> void:
	dialog_array = dialog
	$Sprite2D.texture = image

	text_timer = 0
	line_index = 0
	char_index = 0

	showing_text = true
	set_process(true)

func close() -> void:
	hide()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		if len(dialog_array[line_index]) == char_index:
			$"Press Enter".hide()
			line_index += 1
			char_index = 0

			$Dialog.text = ""

			if line_index != dialog_array.size():
				showing_text = true
			else:
				close()
				set_process(false)
		else:
			$Dialog.text = dialog_array[line_index]
			char_index = len(dialog_array[line_index])
			$"Press Enter".show()
			showing_text = false

	if text_timer <= 0 and showing_text:
		text_timer = TEXT_DELAY

		if len(dialog_array[line_index]) == char_index:
			showing_text = false
			$"Press Enter".show()
			return
			
		$Dialog.text += dialog_array[line_index][char_index]

		char_index += 1
	
	text_timer -= delta
