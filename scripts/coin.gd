extends Node3D

@onready var collision_area: Area3D = $Area3D

var start_y: float = 0.0
var time_passed: float = 0.0

func _ready() -> void:
	start_y = position.y
	collision_area.body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	time_passed += delta
	
	rotate_y(2.0 * delta)
	
	position.y = start_y + (sin(time_passed * 4.0) * 0.15)

func _on_body_entered(body: Node3D) -> void:
	if body.name.to_lower().contains("player"):
		queue_free()
