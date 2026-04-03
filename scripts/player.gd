extends CharacterBody3D

@export var walk_speed: float = 7.0
@export var run_speed: float = 10.0
@export var crouch_speed: float = 2.5

@export var acceleration: float = 5.0
@export var gravity: float = 9.8
@export var jump_power: float = 5.0
@export var mouse_sensitivity: float = 0.3

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D
@onready var collision_shape: CollisionShape3D = $CollisionShape3D
@onready var mesh: MeshInstance3D = $MeshInstance3D

var camera_x_rotation: float = 0.0

var default_head_y: float
var default_shape_height: float
var default_shape_y: float

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	collision_shape.shape = collision_shape.shape.duplicate()
	if mesh.mesh:
		mesh.mesh = mesh.mesh.duplicate()
		
	default_head_y = head.position.y
	default_shape_height = collision_shape.shape.height
	default_shape_y = collision_shape.position.y

func _input(event):
	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		head.rotate_y(deg_to_rad(-event.relative.x * mouse_sensitivity))

		var x_delta = event.relative.y * mouse_sensitivity
		camera_x_rotation = clamp(camera_x_rotation + x_delta, -90.0, 90.0)
		camera.rotation_degrees.x = -camera_x_rotation

func _physics_process(delta):
	var is_crouching = Input.is_key_pressed(KEY_CTRL)
	var is_running = Input.is_key_pressed(KEY_SHIFT) and not is_crouching
	
	var current_speed = walk_speed
	var target_height = default_shape_height
	var target_shape_y = default_shape_y
	var target_head_y = default_head_y
	
	if is_crouching:
		current_speed = crouch_speed
		target_height = default_shape_height * 0.5 
		var height_diff = default_shape_height - target_height
		target_shape_y = default_shape_y - (height_diff / 2.0)
		target_head_y = default_head_y - (height_diff / 2.0)
	elif is_running:
		current_speed = run_speed
		
	var lerp_speed = 10.0
	collision_shape.shape.height = lerp(collision_shape.shape.height, target_height, lerp_speed * delta)
	collision_shape.position.y = lerp(collision_shape.position.y, target_shape_y, lerp_speed * delta)
	
	if mesh.mesh and "height" in mesh.mesh:
		mesh.mesh.height = collision_shape.shape.height
	mesh.position.y = collision_shape.position.y
	
	head.position.y = lerp(head.position.y, target_head_y, lerp_speed * delta)

	var movement_vector = Vector3.ZERO
	if Input.is_action_pressed("movement_forward"):
		movement_vector -= head.basis.z
	if Input.is_action_pressed("movement_backward"):
		movement_vector += head.basis.z
	if Input.is_action_pressed("movement_left"):
		movement_vector -= head.basis.x
	if Input.is_action_pressed("movement_right"):
		movement_vector += head.basis.x

	movement_vector = movement_vector.normalized()

	velocity.x = lerp(velocity.x, movement_vector.x * current_speed, acceleration * delta)
	velocity.z = lerp(velocity.z, movement_vector.z * current_speed, acceleration * delta)

	if not is_on_floor():
		velocity.y -= gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		if not is_crouching:
			velocity.y = jump_power

	move_and_slide()
