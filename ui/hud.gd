class_name Hud
extends CanvasLayer
## Presentation only: the interaction prompt and short messages.

@onready var _prompt: Label = $Prompt
@onready var _message: Label = $Message
@onready var _timer: Timer = $MessageTimer


func _ready() -> void:
	_prompt.hide()
	_message.hide()
	_timer.timeout.connect(_message.hide)


func show_target(target: Interactable) -> void:
	_prompt.visible = target != null
	if target != null:
		_prompt.text = "[E] " + target.prompt


func show_message(text: String) -> void:
	_message.text = text
	_message.show()
	_timer.start()
