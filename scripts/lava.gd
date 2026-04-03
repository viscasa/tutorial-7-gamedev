extends Area3D

func _ready() -> void:
	pass

func _on_body_entered(body: Node3D) -> void:
	if body.name.to_lower().contains("player"):		
		get_tree().call_deferred("reload_current_scene")
