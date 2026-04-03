extends Interactable

@export var light : NodePath
@export var on_by_default = true
@export var energy_when_on = 10
@export var energy_when_off = 3

@onready var light_node : Light3D = get_node(light)

var on = on_by_default

func _ready():
	light_node.light_energy = energy_when_on if on else energy_when_off

func interact():
	if on :
		get_parent().position.z = 25.362
	else :
		get_parent().position.z = 25.03
	on = !on
	light_node.light_energy = energy_when_on if on else energy_when_off
