class_name Interactor
extends Area2D
## Tracks the nearest Interactable in range.

signal target_changed(target: Interactable)

var target: Interactable


func _physics_process(_delta: float) -> void:
	var nearest: Interactable = null
	var best := INF
	for area in get_overlapping_areas():
		var distance := global_position.distance_squared_to(area.global_position)
		if area is Interactable and distance < best:
			nearest = area
			best = distance
	if nearest != target:
		target = nearest
		target_changed.emit(target)


func interact(actor: Node) -> void:
	if is_instance_valid(target):
		target.interact(actor)
