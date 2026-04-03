extends Interactable

signal toggled(is_on: bool)

@onready var tuas: Node3D = $CSGCombiner3D/Node3D
var on : bool = false
var can_interact : bool = true

func interact():
	if not can_interact:
		return
	if on:
		return
	
	on = true
	can_interact = false
	
	var tween = create_tween()
	tween.tween_property(tuas, "rotation_degrees:z", 90, 0.2)
	
	toggled.emit(true)

func reset_lever():
	var tween = create_tween()
	tween.tween_property(tuas, "rotation_degrees:z", 0, 0.2)
	on = false
	can_interact = true
