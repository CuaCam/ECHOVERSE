class_name Interactable
extends Area2D
## Put this on anything the player can use. Listeners connect to `interacted`.

signal interacted(actor: Node)

@export var prompt: String = "Examine"


func interact(actor: Node) -> void:
	interacted.emit(actor)
